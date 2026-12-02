package base.api.feature.personalization.service.impl;

import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.operations.repository.MaintenanceGroupRepository;
import base.api.feature.personalization.dto.response.FavoriteToggleResponseDto;
import base.api.feature.personalization.dto.response.FavoriteWorkspaceDto;
import base.api.feature.personalization.mapper.FavoriteWorkspaceMapper;
import base.api.feature.personalization.repository.IFavoriteWorkspaceRepository;
import base.api.feature.personalization.service.IFavoriteWorkspaceService;
import base.api.feature.resource.repository.IBookableResourceRepository;
import base.api.feature.review.repository.ICustomerReviewRepository;
import base.api.feature.workspace.repository.IMediaRepository;
import base.api.feature.workspace.repository.IWorkspaceRepository;
import base.api.shared.dto.PageRequestDTO;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.personalization.FavoriteWorkspaceModel;
import base.api.shared.entity.workspace.WorkspaceModel;
import base.api.shared.enums.BookableResourceStatus;
import base.api.shared.enums.ReviewStatus;
import base.api.shared.enums.UserRole;
import base.api.shared.enums.WorkspaceStatus;
import base.api.shared.exception.BadRequestException;
import base.api.shared.exception.ForbiddenException;
import base.api.shared.exception.NotFoundException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.TransactionDefinition;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionOperations;
import org.springframework.transaction.support.TransactionTemplate;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;

@Slf4j
@Service
@Transactional(readOnly = true)
public class FavoriteWorkspaceServiceImpl implements IFavoriteWorkspaceService {

    private static final Map<String, String> SORT_PROPERTY_MAP = Map.of(
            "createdAt", "createdAt",
            "workspaceName", "workspace.name"
    );

    private final IFavoriteWorkspaceRepository favoriteWorkspaceRepository;
    private final IUserRepository userRepository;
    private final IWorkspaceRepository workspaceRepository;
    private final MaintenanceGroupRepository maintenanceGroupRepository;
    private final IBookableResourceRepository bookableResourceRepository;
    private final ICustomerReviewRepository customerReviewRepository;
    private final IMediaRepository mediaRepository;
    private final TransactionOperations requiresNewTx;

    @Autowired
    public FavoriteWorkspaceServiceImpl(
            IFavoriteWorkspaceRepository favoriteWorkspaceRepository,
            IUserRepository userRepository,
            IWorkspaceRepository workspaceRepository,
            MaintenanceGroupRepository maintenanceGroupRepository,
            IBookableResourceRepository bookableResourceRepository,
            ICustomerReviewRepository customerReviewRepository,
            IMediaRepository mediaRepository,
            PlatformTransactionManager transactionManager) {
        this(
                favoriteWorkspaceRepository,
                userRepository,
                workspaceRepository,
                maintenanceGroupRepository,
                bookableResourceRepository,
                customerReviewRepository,
                mediaRepository,
                buildRequiresNewTemplate(transactionManager));
    }

    FavoriteWorkspaceServiceImpl(
            IFavoriteWorkspaceRepository favoriteWorkspaceRepository,
            IUserRepository userRepository,
            IWorkspaceRepository workspaceRepository,
            MaintenanceGroupRepository maintenanceGroupRepository,
            IBookableResourceRepository bookableResourceRepository,
            ICustomerReviewRepository customerReviewRepository,
            IMediaRepository mediaRepository,
            TransactionOperations requiresNewTx) {
        this.favoriteWorkspaceRepository = favoriteWorkspaceRepository;
        this.userRepository = userRepository;
        this.workspaceRepository = workspaceRepository;
        this.maintenanceGroupRepository = maintenanceGroupRepository;
        this.bookableResourceRepository = bookableResourceRepository;
        this.customerReviewRepository = customerReviewRepository;
        this.mediaRepository = mediaRepository;
        this.requiresNewTx = requiresNewTx != null ? requiresNewTx : TransactionOperations.withoutTransaction();
    }

    private static TransactionOperations buildRequiresNewTemplate(PlatformTransactionManager transactionManager) {
        if (transactionManager == null) {
            return TransactionOperations.withoutTransaction();
        }
        TransactionTemplate template = new TransactionTemplate(transactionManager);
        template.setPropagationBehavior(TransactionDefinition.PROPAGATION_REQUIRES_NEW);
        return template;
    }

    @Override
    public Page<FavoriteWorkspaceDto> getMyFavorites(Long customerId, PageRequestDTO pageRequest) {
        UserModel customer = validateCustomerUser(customerId);
        Pageable pageable = buildStablePageable(pageRequest);
        LocalDateTime now = LocalDateTime.now();

        Page<FavoriteWorkspaceModel> page = favoriteWorkspaceRepository.findVisibleFavoritesPage(
                customer.getId(), now, pageable);

        if (page.isEmpty()) {
            return Page.empty(pageable);
        }

        List<Long> workspaceIds = page.getContent().stream()
                .map(FavoriteWorkspaceModel::getWorkspace)
                .filter(Objects::nonNull)
                .map(WorkspaceModel::getId)
                .filter(Objects::nonNull)
                .distinct()
                .toList();

        Map<Long, BigDecimal> minPrices = loadMinPrices(workspaceIds);
        Map<Long, RatingSummary> ratings = loadRatingSummaries(workspaceIds);
        Map<Long, String> coverUrls = loadCoverUrls(workspaceIds);

        return page.map(fav -> {
            Long wsId = fav.getWorkspace() != null ? fav.getWorkspace().getId() : null;
            RatingSummary rating = wsId != null ? ratings.get(wsId) : null;
            return FavoriteWorkspaceMapper.toDto(
                    fav,
                    wsId != null ? minPrices.get(wsId) : null,
                    rating != null ? rating.avgRating() : null,
                    rating != null ? rating.reviewCount() : 0L,
                    wsId != null ? coverUrls.get(wsId) : null);
        });
    }

    @Override
    public List<Long> getMyFavoriteWorkspaceIds(Long customerId) {
        UserModel customer = validateCustomerUser(customerId);
        return favoriteWorkspaceRepository.findVisibleFavoriteWorkspaceIds(
                customer.getId(), LocalDateTime.now());
    }

    @Override
    @Transactional(propagation = Propagation.NOT_SUPPORTED)
    public FavoriteToggleResponseDto addFavorite(Long customerId, Long workspaceId) {
        UserModel customer = validateCustomerUser(customerId);
        validateWorkspaceId(workspaceId);
        validateVisibleWorkspace(workspaceId);

        FavoriteWorkspaceModel existing = favoriteWorkspaceRepository
                .findByCustomerIdAndWorkspaceId(customer.getId(), workspaceId)
                .orElse(null);

        if (existing != null) {
            return FavoriteToggleResponseDto.builder()
                    .workspaceId(workspaceId)
                    .isFavorited(Boolean.TRUE)
                    .favoritedAt(existing.getCreatedAt())
                    .build();
        }

        try {
            FavoriteWorkspaceModel saved = requiresNewTx.execute(status -> {
                FavoriteWorkspaceModel model = new FavoriteWorkspaceModel();
                model.setId(new FavoriteWorkspaceModel.Key(customer.getId(), workspaceId));
                model.setCustomer(userRepository.getReferenceById(customer.getId()));
                model.setWorkspace(workspaceRepository.getReferenceById(workspaceId));
                return favoriteWorkspaceRepository.saveAndFlush(model);
            });
            LocalDateTime favoritedAt = saved != null ? saved.getCreatedAt() : LocalDateTime.now();
            log.info("Khách hàng ID: {} đã thêm workspace ID: {} vào danh sách yêu thích", customer.getId(), workspaceId);
            return FavoriteToggleResponseDto.builder()
                    .workspaceId(workspaceId)
                    .isFavorited(Boolean.TRUE)
                    .favoritedAt(favoritedAt)
                    .build();
        } catch (DataIntegrityViolationException ex) {
            // Giao dịch con REQUIRES_NEW đã rollback riêng; đọc lại bản ghi vừa được luồng song song ghi thành công.
            FavoriteWorkspaceModel concurrentWinner = favoriteWorkspaceRepository
                    .findByCustomerIdAndWorkspaceId(customer.getId(), workspaceId)
                    .orElseThrow(() -> ex);
            return FavoriteToggleResponseDto.builder()
                    .workspaceId(workspaceId)
                    .isFavorited(Boolean.TRUE)
                    .favoritedAt(concurrentWinner.getCreatedAt())
                    .build();
        }
    }

    @Override
    @Transactional
    public FavoriteToggleResponseDto removeFavorite(Long customerId, Long workspaceId) {
        UserModel customer = validateCustomerUser(customerId);
        validateWorkspaceId(workspaceId);

        int deleted = favoriteWorkspaceRepository.deleteByCustomerIdAndWorkspaceId(customer.getId(), workspaceId);
        if (deleted > 0) {
            log.info("Khách hàng ID: {} đã bỏ workspace ID: {} khỏi danh sách yêu thích", customer.getId(), workspaceId);
        }

        return FavoriteToggleResponseDto.builder()
                .workspaceId(workspaceId)
                .isFavorited(Boolean.FALSE)
                .favoritedAt(null)
                .build();
    }

    private UserModel validateCustomerUser(Long actorId) {
        if (actorId == null) {
            throw new ForbiddenException("Yêu cầu xác thực tài khoản");
        }
        UserModel user = userRepository.findById(actorId)
                .orElseThrow(() -> new NotFoundException("Không tìm thấy thông tin tài khoản"));
        if (user.getRole() != UserRole.USER) {
            throw new ForbiddenException("Chức năng không gian yêu thích chỉ áp dụng cho tài khoản Khách hàng (Customer)");
        }
        return user;
    }

    private void validateWorkspaceId(Long workspaceId) {
        if (workspaceId == null || workspaceId <= 0) {
            throw new BadRequestException("ID không gian làm việc phải là số nguyên dương");
        }
    }

    private void validateVisibleWorkspace(Long workspaceId) {
        WorkspaceModel workspace = workspaceRepository.findById(workspaceId)
                .orElseThrow(() -> new NotFoundException("Không tìm thấy không gian làm việc hoặc không gian hiện không khả dụng"));
        if (workspace.getBaseStatus() != WorkspaceStatus.ACTIVE) {
            throw new NotFoundException("Không tìm thấy không gian làm việc hoặc không gian hiện không khả dụng");
        }
        LocalDateTime now = LocalDateTime.now();
        if (maintenanceGroupRepository != null
                && maintenanceGroupRepository.wholeWorkspaceOverlaps(workspaceId, now, now.plusNanos(1))) {
            throw new NotFoundException("Không tìm thấy không gian làm việc hoặc không gian hiện không khả dụng");
        }
    }

    private Pageable buildStablePageable(PageRequestDTO pageRequest) {
        int pageNum = pageRequest != null && pageRequest.getPage() > 0 ? pageRequest.getPage() - 1 : 0;
        int pageSize = pageRequest != null
                ? Math.min(PageRequestDTO.MAX_PAGE_SIZE, Math.max(1, pageRequest.getSize()))
                : PageRequestDTO.DEFAULT_PAGE_SIZE;

        String requestedSort = pageRequest != null && pageRequest.getSortBy() != null
                ? pageRequest.getSortBy().trim()
                : null;
        String mappedProperty = requestedSort != null
                ? SORT_PROPERTY_MAP.getOrDefault(requestedSort, "createdAt")
                : "createdAt";

        String rawDir = pageRequest != null && pageRequest.getSortDir() != null
                ? pageRequest.getSortDir().trim().toLowerCase(Locale.ROOT)
                : "desc";
        Sort.Direction direction = "asc".equals(rawDir) ? Sort.Direction.ASC : Sort.Direction.DESC;

        Sort stableSort = Sort.by(
                new Sort.Order(direction, mappedProperty),
                Sort.Order.desc("id.workspaceId"));
        return PageRequest.of(pageNum, pageSize, stableSort);
    }

    private Map<Long, BigDecimal> loadMinPrices(List<Long> workspaceIds) {
        if (bookableResourceRepository == null || workspaceIds.isEmpty()) {
            return Collections.emptyMap();
        }
        List<Object[]> rows = bookableResourceRepository.findMinPricePerHourByWorkspaceIds(
                workspaceIds, BookableResourceStatus.ACTIVE);
        if (rows == null || rows.isEmpty()) {
            return Collections.emptyMap();
        }
        Map<Long, BigDecimal> map = new HashMap<>();
        for (Object[] row : rows) {
            if (row != null && row.length >= 2 && row[0] instanceof Number wsId && row[1] instanceof BigDecimal price) {
                map.put(wsId.longValue(), price);
            }
        }
        return map;
    }

    private record RatingSummary(Double avgRating, Long reviewCount) {}

    private Map<Long, RatingSummary> loadRatingSummaries(List<Long> workspaceIds) {
        if (customerReviewRepository == null || workspaceIds.isEmpty()) {
            return Collections.emptyMap();
        }
        List<Object[]> rows = customerReviewRepository.findRatingSummariesByWorkspaceIds(
                workspaceIds, ReviewStatus.PUBLISHED);
        if (rows == null || rows.isEmpty()) {
            return Collections.emptyMap();
        }
        Map<Long, RatingSummary> map = new HashMap<>();
        for (Object[] row : rows) {
            if (row != null && row.length >= 3 && row[0] instanceof Number wsId) {
                Double avg = row[1] instanceof Number n ? n.doubleValue() : null;
                Long cnt = row[2] instanceof Number n ? n.longValue() : 0L;
                map.put(wsId.longValue(), new RatingSummary(avg, cnt));
            }
        }
        return map;
    }

    private Map<Long, String> loadCoverUrls(List<Long> workspaceIds) {
        if (mediaRepository == null || workspaceIds.isEmpty()) {
            return Collections.emptyMap();
        }
        List<Object[]> rows = mediaRepository.findCoverUrlsByWorkspaceIds(workspaceIds);
        if (rows == null || rows.isEmpty()) {
            return Collections.emptyMap();
        }
        Map<Long, String> map = new HashMap<>();
        for (Object[] row : rows) {
            if (row != null && row.length >= 2 && row[0] instanceof Number wsId && row[1] instanceof String url) {
                map.putIfAbsent(wsId.longValue(), url);
            }
        }
        return map;
    }
}

