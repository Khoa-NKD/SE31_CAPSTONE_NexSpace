package base.api.feature.personalization.service;

import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.operations.repository.MaintenanceGroupRepository;
import base.api.feature.personalization.dto.response.FavoriteToggleResponseDto;
import base.api.feature.personalization.dto.response.FavoriteWorkspaceDto;
import base.api.feature.personalization.repository.IFavoriteWorkspaceRepository;
import base.api.feature.personalization.service.impl.FavoriteWorkspaceServiceImpl;
import base.api.feature.resource.repository.IBookableResourceRepository;
import base.api.feature.review.repository.ICustomerReviewRepository;
import base.api.feature.workspace.repository.IMediaRepository;
import base.api.feature.workspace.repository.IWorkspaceRepository;
import base.api.shared.dto.PageRequestDTO;
import base.api.shared.entity.RoleModel;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.personalization.FavoriteWorkspaceModel;
import base.api.shared.entity.workspace.WorkspaceModel;
import base.api.shared.enums.BookingConfirmationMode;
import base.api.shared.enums.UserStatus;
import base.api.shared.enums.WorkspaceCategory;
import base.api.shared.enums.WorkspaceStatus;
import base.api.shared.exception.BadRequestException;
import base.api.shared.exception.ForbiddenException;
import base.api.shared.exception.NotFoundException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.transaction.PlatformTransactionManager;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class FavoriteWorkspaceServiceImplTest {

    @Mock private IFavoriteWorkspaceRepository favoriteWorkspaceRepository;
    @Mock private IUserRepository userRepository;
    @Mock private IWorkspaceRepository workspaceRepository;
    @Mock private MaintenanceGroupRepository maintenanceGroupRepository;
    @Mock private IBookableResourceRepository bookableResourceRepository;
    @Mock private ICustomerReviewRepository customerReviewRepository;
    @Mock private IMediaRepository mediaRepository;

    private FavoriteWorkspaceServiceImpl service;
    private UserModel customerUser;
    private UserModel organizerUser;
    private WorkspaceModel activeWorkspace;

    @BeforeEach
    void setUp() {
        service = new FavoriteWorkspaceServiceImpl(
                favoriteWorkspaceRepository,
                userRepository,
                workspaceRepository,
                maintenanceGroupRepository,
                bookableResourceRepository,
                customerReviewRepository,
                mediaRepository,
                (PlatformTransactionManager) null);

        customerUser = new UserModel();
        customerUser.setId(10L);
        customerUser.setUserName("customer10");
        customerUser.setStatus(UserStatus.ACTIVE);
        customerUser.setRoleEntity(new RoleModel("USER", "Customer"));

        organizerUser = new UserModel();
        organizerUser.setId(20L);
        organizerUser.setUserName("org20");
        organizerUser.setStatus(UserStatus.ACTIVE);
        organizerUser.setRoleEntity(new RoleModel("ORGANIZER", "Organizer"));

        activeWorkspace = new WorkspaceModel();
        activeWorkspace.setId(101L);
        activeWorkspace.setName("NexSpace Central");
        activeWorkspace.setCategory(WorkspaceCategory.COWORKING_HUB);
        activeWorkspace.setDistrict("Quận 1");
        activeWorkspace.setCity("Hồ Chí Minh");
        activeWorkspace.setAddress("72 Lê Thánh Tôn");
        activeWorkspace.setBookingConfirmationMode(BookingConfirmationMode.INSTANT);
        activeWorkspace.setStatus(WorkspaceStatus.ACTIVE);
    }

    @Test
    @DisplayName("addFavorite - Thêm mới thành công khi workspace ACTIVE và không bảo trì")
    void addFavorite_Success() {
        when(userRepository.findById(10L)).thenReturn(Optional.of(customerUser));
        when(userRepository.getReferenceById(10L)).thenReturn(customerUser);
        when(workspaceRepository.findById(101L)).thenReturn(Optional.of(activeWorkspace));
        when(workspaceRepository.getReferenceById(101L)).thenReturn(activeWorkspace);
        when(maintenanceGroupRepository.wholeWorkspaceOverlaps(eq(101L), any(), any())).thenReturn(false);
        when(favoriteWorkspaceRepository.findByCustomerIdAndWorkspaceId(10L, 101L)).thenReturn(Optional.empty());
        when(favoriteWorkspaceRepository.saveAndFlush(any(FavoriteWorkspaceModel.class))).thenAnswer(inv -> {
            FavoriteWorkspaceModel saved = inv.getArgument(0);
            saved.setCreatedAt(LocalDateTime.of(2026, 12, 2, 8, 0));
            return saved;
        });

        FavoriteToggleResponseDto result = service.addFavorite(10L, 101L);

        assertThat(result.getWorkspaceId()).isEqualTo(101L);
        assertThat(result.getIsFavorited()).isTrue();
        assertThat(result.getFavoritedAt()).isEqualTo(LocalDateTime.of(2026, 12, 2, 8, 0));
        verify(favoriteWorkspaceRepository).saveAndFlush(any(FavoriteWorkspaceModel.class));
    }

    @Test
    @DisplayName("addFavorite - Idempotent giữ nguyên createdAt và groupName khi đã tồn tại")
    void addFavorite_IdempotentWhenAlreadyFavorited() {
        LocalDateTime originalTime = LocalDateTime.of(2026, 11, 15, 10, 30);
        FavoriteWorkspaceModel existing = new FavoriteWorkspaceModel();
        existing.setId(new FavoriteWorkspaceModel.Key(10L, 101L));
        existing.setGroupName("Existing Group");
        existing.setCreatedAt(originalTime);

        when(userRepository.findById(10L)).thenReturn(Optional.of(customerUser));
        when(workspaceRepository.findById(101L)).thenReturn(Optional.of(activeWorkspace));
        when(maintenanceGroupRepository.wholeWorkspaceOverlaps(eq(101L), any(), any())).thenReturn(false);
        when(favoriteWorkspaceRepository.findByCustomerIdAndWorkspaceId(10L, 101L)).thenReturn(Optional.of(existing));

        FavoriteToggleResponseDto result = service.addFavorite(10L, 101L);

        assertThat(result.getIsFavorited()).isTrue();
        assertThat(result.getFavoritedAt()).isEqualTo(originalTime);
        assertThat(existing.getGroupName()).isEqualTo("Existing Group");
        verify(favoriteWorkspaceRepository, never()).saveAndFlush(any());
    }

    @Test
    @DisplayName("addFavorite - Xử lý an toàn khi xảy ra DataIntegrityViolationException do ghi đồng thời")
    void addFavorite_ConcurrentInsertHandledGracefully() {
        LocalDateTime winnerTime = LocalDateTime.of(2026, 12, 2, 8, 5);
        FavoriteWorkspaceModel winner = new FavoriteWorkspaceModel();
        winner.setId(new FavoriteWorkspaceModel.Key(10L, 101L));
        winner.setCreatedAt(winnerTime);

        when(userRepository.findById(10L)).thenReturn(Optional.of(customerUser));
        when(userRepository.getReferenceById(10L)).thenReturn(customerUser);
        when(workspaceRepository.findById(101L)).thenReturn(Optional.of(activeWorkspace));
        when(workspaceRepository.getReferenceById(101L)).thenReturn(activeWorkspace);
        when(maintenanceGroupRepository.wholeWorkspaceOverlaps(eq(101L), any(), any())).thenReturn(false);
        when(favoriteWorkspaceRepository.findByCustomerIdAndWorkspaceId(10L, 101L))
                .thenReturn(Optional.empty())
                .thenReturn(Optional.of(winner));
        when(favoriteWorkspaceRepository.saveAndFlush(any(FavoriteWorkspaceModel.class)))
                .thenThrow(new DataIntegrityViolationException("Duplicate entry"));

        FavoriteToggleResponseDto result = service.addFavorite(10L, 101L);

        assertThat(result.getWorkspaceId()).isEqualTo(101L);
        assertThat(result.getIsFavorited()).isTrue();
        assertThat(result.getFavoritedAt()).isEqualTo(winnerTime);
    }

    @Test
    @DisplayName("addFavorite - Ném NotFoundException khi workspace không tồn tại hoặc không ACTIVE")
    void addFavorite_NotFoundWhenWorkspaceHiddenOrMissing() {
        when(userRepository.findById(10L)).thenReturn(Optional.of(customerUser));
        when(workspaceRepository.findById(999L)).thenReturn(Optional.empty());

        assertThatThrownBy(() -> service.addFavorite(10L, 999L))
                .isInstanceOf(NotFoundException.class);

        WorkspaceModel inactiveWs = new WorkspaceModel();
        inactiveWs.setId(102L);
        inactiveWs.setStatus(WorkspaceStatus.INACTIVE);
        when(workspaceRepository.findById(102L)).thenReturn(Optional.of(inactiveWs));

        assertThatThrownBy(() -> service.addFavorite(10L, 102L))
                .isInstanceOf(NotFoundException.class);
    }

    @Test
    @DisplayName("addFavorite - Ném NotFoundException khi workspace đang bảo trì toàn không gian")
    void addFavorite_NotFoundWhenUnderWholeWorkspaceMaintenance() {
        when(userRepository.findById(10L)).thenReturn(Optional.of(customerUser));
        when(workspaceRepository.findById(101L)).thenReturn(Optional.of(activeWorkspace));
        when(maintenanceGroupRepository.wholeWorkspaceOverlaps(eq(101L), any(), any())).thenReturn(true);

        assertThatThrownBy(() -> service.addFavorite(10L, 101L))
                .isInstanceOf(NotFoundException.class);
    }

    @Test
    @DisplayName("removeFavorite - Idempotent và cho phép xóa ngay cả khi workspace đã ẩn")
    void removeFavorite_IdempotentAndWorksForInactiveWorkspace() {
        when(userRepository.findById(10L)).thenReturn(Optional.of(customerUser));
        when(favoriteWorkspaceRepository.deleteByCustomerIdAndWorkspaceId(10L, 102L)).thenReturn(0);

        FavoriteToggleResponseDto result = service.removeFavorite(10L, 102L);

        assertThat(result.getWorkspaceId()).isEqualTo(102L);
        assertThat(result.getIsFavorited()).isFalse();
        assertThat(result.getFavoritedAt()).isNull();
        verify(workspaceRepository, never()).findById(any());
    }

    @Test
    @DisplayName("Validation - Từ chối workspaceId <= 0 và từ chối role không phải USER")
    void validation_InvalidIdAndWrongRole() {
        when(userRepository.findById(10L)).thenReturn(Optional.of(customerUser));
        assertThatThrownBy(() -> service.addFavorite(10L, 0L)).isInstanceOf(BadRequestException.class);
        assertThatThrownBy(() -> service.removeFavorite(10L, -5L)).isInstanceOf(BadRequestException.class);

        when(userRepository.findById(20L)).thenReturn(Optional.of(organizerUser));
        assertThatThrownBy(() -> service.getMyFavoriteWorkspaceIds(20L)).isInstanceOf(ForbiddenException.class);
        assertThatThrownBy(() -> service.addFavorite(20L, 101L)).isInstanceOf(ForbiddenException.class);
    }

    @Test
    @DisplayName("getMyFavorites - Fallback allowlist sortBy an toàn + batch loading")
    void getMyFavorites_FallbackSortAndBatchMapping() {
        when(userRepository.findById(10L)).thenReturn(Optional.of(customerUser));

        FavoriteWorkspaceModel fav = new FavoriteWorkspaceModel();
        fav.setId(new FavoriteWorkspaceModel.Key(10L, 101L));
        fav.setCustomer(customerUser);
        fav.setWorkspace(activeWorkspace);
        fav.setCreatedAt(LocalDateTime.of(2026, 12, 2, 8, 0));

        when(favoriteWorkspaceRepository.findVisibleFavoritesPage(eq(10L), any(), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(fav)));
        when(bookableResourceRepository.findMinPricePerHourByWorkspaceIds(eq(List.of(101L)), any()))
                .thenReturn(List.<Object[]>of(new Object[]{101L, BigDecimal.valueOf(50000)}));
        when(customerReviewRepository.findRatingSummariesByWorkspaceIds(eq(List.of(101L)), any()))
                .thenReturn(List.<Object[]>of(new Object[]{101L, 4.9, 12L}));
        when(mediaRepository.findCoverUrlsByWorkspaceIds(eq(List.of(101L))))
                .thenReturn(List.<Object[]>of(new Object[]{101L, "https://cdn.example/cover.jpg"}));

        PageRequestDTO request = new PageRequestDTO();
        request.setPage(1);
        request.setSize(10);
        request.setSortBy("maliciousField; DROP TABLE users");
        request.setSortDir("asc");

        Page<FavoriteWorkspaceDto> page = service.getMyFavorites(10L, request);

        ArgumentCaptor<Pageable> pageableCaptor = ArgumentCaptor.forClass(Pageable.class);
        verify(favoriteWorkspaceRepository).findVisibleFavoritesPage(eq(10L), any(), pageableCaptor.capture());
        Pageable captured = pageableCaptor.getValue();
        assertThat(captured.getSort().getOrderFor("createdAt")).isNotNull();
        assertThat(captured.getSort().getOrderFor("createdAt").getDirection()).isEqualTo(Sort.Direction.ASC);
        assertThat(captured.getSort().getOrderFor("id.workspaceId")).isNotNull();

        assertThat(page.getContent()).hasSize(1);
        FavoriteWorkspaceDto dto = page.getContent().get(0);
        assertThat(dto.getWorkspaceId()).isEqualTo(101L);
        assertThat(dto.getPricePerHour()).isEqualByComparingTo("50000");
        assertThat(dto.getRating()).isEqualTo(4.9);
        assertThat(dto.getReviewsCount()).isEqualTo(12L);
        assertThat(dto.getCoverImageUrl()).isEqualTo("https://cdn.example/cover.jpg");
    }
}
