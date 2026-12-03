package base.api.feature.review.service.impl;

import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.booking.repository.IBookingRepository;
import base.api.feature.review.dto.request.SubmitFeedbackRequestDto;
import base.api.feature.review.dto.response.FeedbackInfoResponseDto;
import base.api.feature.review.dto.response.ReviewItemDto;
import base.api.feature.review.dto.response.ReviewSummaryResponseDto;
import base.api.feature.review.dto.response.SubmitFeedbackResponseDto;
import base.api.feature.review.exception.FeedbackTokenException;
import base.api.feature.review.mapper.CustomerReviewMapper;
import base.api.feature.review.repository.ICustomerReviewRepository;
import base.api.feature.review.repository.IReviewReactionRepository;
import base.api.feature.review.service.FeedbackTokenService;
import base.api.feature.review.service.IPublicReviewService;
import base.api.feature.workspace.repository.IWorkspaceRepository;
import base.api.shared.entity.booking.BookingModel;
import base.api.shared.entity.review.CustomerReviewModel;
import base.api.shared.entity.review.ReviewReactionModel;
import base.api.shared.enums.BookingStatus;
import base.api.shared.enums.ReviewStatus;
import base.api.shared.exception.BadRequestException;
import base.api.shared.exception.ConflictException;
import base.api.shared.exception.NotFoundException;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDateTime;
import java.util.*;

@Service
@RequiredArgsConstructor
@Slf4j
public class PublicReviewServiceImpl implements IPublicReviewService {

    public static final Set<String> REQUIRED_DIMENSIONS = Set.of(
            "staffAttitude",
            "facilities",
            "quietness",
            "cleanliness",
            "spaceComfort"
    );

    private static final BigDecimal MIN_RATING = new BigDecimal("0.0");
    private static final BigDecimal MAX_RATING = new BigDecimal("5.0");
    private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();

    private final ICustomerReviewRepository customerReviewRepository;
    private final IReviewReactionRepository reviewReactionRepository;
    private final IBookingRepository bookingRepository;
    private final IWorkspaceRepository workspaceRepository;
    private final IUserRepository userRepository;
    private final FeedbackTokenService feedbackTokenService;

    @Value("${app.feedback.enabled:false}")
    private boolean feedbackEnabled;

    @Override
    @Transactional(readOnly = true)
    public ReviewSummaryResponseDto getWorkspaceReviews(Long workspaceId, Long resourceId, Long currentUserId) {
        if (!workspaceRepository.existsById(workspaceId)) {
            throw new NotFoundException("Workspace not found: " + workspaceId);
        }

        PageRequest pageRequest = PageRequest.of(0, 50, Sort.by(Sort.Direction.DESC, "createdAt"));
        Page<CustomerReviewModel> reviewPage = customerReviewRepository.findByWorkspaceIdAndOptionalResourceIdAndStatus(
                workspaceId, resourceId, ReviewStatus.PUBLISHED, pageRequest);

        List<CustomerReviewModel> content = reviewPage.getContent();
        List<Long> reviewIds = content.stream().map(CustomerReviewModel::getId).toList();

        Map<Long, Long> reactionCounts = new HashMap<>();
        Set<Long> userReactedIds = new HashSet<>();

        if (!reviewIds.isEmpty()) {
            for (Object[] row : reviewReactionRepository.countReactionsByReviewIds(reviewIds)) {
                Long rId = (Long) row[0];
                Long count = (Long) row[1];
                reactionCounts.put(rId, count);
            }
            if (currentUserId != null) {
                userReactedIds.addAll(reviewReactionRepository.findReactedReviewIdsByCustomer(reviewIds, currentUserId));
            }
        }

        List<ReviewItemDto> reviewDtos = content.stream().map(model -> {
            long helpfulCount = reactionCounts.getOrDefault(model.getId(), 0L);
            boolean userHasReacted = userReactedIds.contains(model.getId());
            return CustomerReviewMapper.toDto(model, helpfulCount, userHasReacted);
        }).toList();

        List<CustomerReviewModel> statsSource = resourceId != null
                ? content
                : customerReviewRepository.findAllPublishedByWorkspaceId(workspaceId, ReviewStatus.PUBLISHED);

        double avgRating = 0.0;
        Map<String, Double> dimensionAverages = new LinkedHashMap<>();

        if (!statsSource.isEmpty()) {
            BigDecimal sum = statsSource.stream()
                    .map(CustomerReviewModel::getRating)
                    .filter(Objects::nonNull)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);

            avgRating = sum.divide(BigDecimal.valueOf(statsSource.size()), 1, RoundingMode.HALF_UP).doubleValue();

            Map<String, List<BigDecimal>> dimAccumulator = new LinkedHashMap<>();
            for (CustomerReviewModel rev : statsSource) {
                String dimJson = rev.getDimensionRatings();
                if (dimJson != null && !dimJson.isBlank()) {
                    try {
                        Map<String, BigDecimal> dims = OBJECT_MAPPER.readValue(dimJson, new TypeReference<>() {});
                        dims.forEach((key, val) -> {
                            if (val != null) {
                                dimAccumulator.computeIfAbsent(key, k -> new ArrayList<>()).add(val);
                            }
                        });
                    } catch (Exception ignored) {
                    }
                }
            }

            dimAccumulator.forEach((key, list) -> {
                if (!list.isEmpty()) {
                    BigDecimal dimSum = list.stream().reduce(BigDecimal.ZERO, BigDecimal::add);
                    double dimAvg = dimSum.divide(BigDecimal.valueOf(list.size()), 1, RoundingMode.HALF_UP).doubleValue();
                    dimensionAverages.put(key, dimAvg);
                }
            });
        }

        long totalReviews = resourceId != null ? reviewPage.getTotalElements() : statsSource.size();

        return ReviewSummaryResponseDto.builder()
                .averageRating(avgRating)
                .totalReviews(totalReviews)
                .dimensionAverages(dimensionAverages)
                .reviews(reviewDtos)
                .build();
    }

    @Override
    @Transactional
    public boolean toggleHelpfulReaction(Long reviewId, Long customerId) {
        CustomerReviewModel review = customerReviewRepository.findById(reviewId)
                .orElseThrow(() -> new NotFoundException("Review not found: " + reviewId));

        var customer = userRepository.findById(customerId)
                .orElseThrow(() -> new NotFoundException("User not found: " + customerId));

        if (reviewReactionRepository.existsByIdReviewIdAndIdCustomerId(reviewId, customerId)) {
            reviewReactionRepository.deleteByIdReviewIdAndIdCustomerId(reviewId, customerId);
            return false;
        } else {
            ReviewReactionModel reaction = new ReviewReactionModel();
            reaction.setId(new ReviewReactionModel.Key(reviewId, customerId));
            reaction.setReview(review);
            reaction.setCustomer(customer);
            reviewReactionRepository.save(reaction);
            return true;
        }
    }

    @Override
    @Transactional(readOnly = true)
    public FeedbackInfoResponseDto getFeedbackInfo(String rawToken, Long currentUserId) {
        ensureFeedbackFeatureEnabled();
        Long bookingId = feedbackTokenService.verifyAndExtractBookingId(rawToken);

        BookingModel booking = bookingRepository.findById(bookingId)
                .orElseThrow(() -> new NotFoundException("Không tìm thấy đơn đặt chỗ"));

        verifyBookingCustomerMatch(booking, currentUserId);

        boolean alreadyReviewed = customerReviewRepository.findByBookingId(bookingId).isPresent();

        if (!alreadyReviewed && booking.getStatus() != BookingStatus.COMPLETED) {
            throw new FeedbackTokenException(HttpStatus.CONFLICT, "BOOKING_NOT_COMPLETED",
                    "Đơn đặt chỗ chưa ở trạng thái hoàn tất để đánh giá.");
        }

        return FeedbackInfoResponseDto.builder()
                .workspaceId(booking.getWorkspace().getId())
                .workspaceName(booking.getWorkspace().getName())
                .resourceName(booking.getResource() != null ? booking.getResource().getName() : null)
                .bookingCode(booking.getBookingCode())
                .startTime(booking.getStartTime())
                .endTime(booking.getEndTime())
                .alreadyReviewed(alreadyReviewed)
                .build();
    }

    @Override
    @Transactional
    public SubmitFeedbackResponseDto submitFeedback(SubmitFeedbackRequestDto request, Long currentUserId) {
        ensureFeedbackFeatureEnabled();
        Long bookingId = feedbackTokenService.verifyAndExtractBookingId(request.getToken());

        String normalizedContent = normalizeAndValidateContent(request.getContent());
        Map<String, BigDecimal> validatedDimensions = validateDimensions(request.getDimensionRatings());

        BookingModel booking = bookingRepository.findByIdForUpdate(bookingId)
                .orElseThrow(() -> new NotFoundException("Không tìm thấy đơn đặt chỗ"));

        verifyBookingCustomerMatch(booking, currentUserId);

        if (booking.getStatus() != BookingStatus.COMPLETED) {
            throw new FeedbackTokenException(HttpStatus.CONFLICT, "BOOKING_NOT_COMPLETED",
                    "Đơn đặt chỗ chưa ở trạng thái hoàn tất để đánh giá.");
        }

        if (customerReviewRepository.findByBookingId(bookingId).isPresent()) {
            throw new FeedbackTokenException(HttpStatus.CONFLICT, "ALREADY_REVIEWED",
                    "Đơn đặt chỗ này đã được đánh giá trước đó.");
        }

        BigDecimal total = validatedDimensions.values().stream()
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal finalRating = total.divide(BigDecimal.valueOf(REQUIRED_DIMENSIONS.size()), 1, RoundingMode.HALF_UP);

        String dimensionJson;
        try {
            dimensionJson = OBJECT_MAPPER.writeValueAsString(validatedDimensions);
        } catch (Exception e) {
            throw new BadRequestException("Không thể xử lý dữ liệu điểm tiêu chí");
        }

        CustomerReviewModel review = new CustomerReviewModel();
        review.setBooking(booking);
        review.setWorkspace(booking.getWorkspace());
        review.setRating(finalRating);
        review.setDimensionRatings(dimensionJson);
        review.setContent(normalizedContent);
        review.setStatus(ReviewStatus.PUBLISHED);

        LocalDateTime now = LocalDateTime.now();
        try {
            CustomerReviewModel saved = customerReviewRepository.saveAndFlush(review);
            return SubmitFeedbackResponseDto.builder()
                    .reviewId(saved.getId())
                    .rating(saved.getRating())
                    .submittedAt(saved.getCreatedAt() != null ? saved.getCreatedAt() : now)
                    .build();
        } catch (DataIntegrityViolationException ex) {
            throw new ConflictException("Đơn đặt chỗ này đã được đánh giá trước đó.");
        }
    }

    private void ensureFeedbackFeatureEnabled() {
        if (!feedbackEnabled) {
            throw new FeedbackTokenException(HttpStatus.SERVICE_UNAVAILABLE, "FEATURE_DISABLED",
                    "Chức năng đánh giá qua email hiện đang tạm ngưng.");
        }
    }

    private void verifyBookingCustomerMatch(BookingModel booking, Long currentUserId) {
        Long bookingCustomerId = booking.getCustomer() != null ? booking.getCustomer().getId() : null;
        if (currentUserId == null || bookingCustomerId == null || !bookingCustomerId.equals(currentUserId)) {
            throw new FeedbackTokenException(HttpStatus.FORBIDDEN, "EMAIL_MISMATCH",
                    "Tài khoản đang đăng nhập không trùng với Gmail đặt chỗ nên không thể gửi đánh giá.");
        }
    }

    private String normalizeAndValidateContent(String content) {
        if (content == null || content.trim().isEmpty()) {
            throw new BadRequestException("Vui lòng nhập lời nhận xét về không gian làm việc");
        }
        String trimmed = content.trim();
        if (trimmed.length() > 2000) {
            throw new BadRequestException("Lời nhận xét không được vượt quá 2.000 ký tự");
        }
        return trimmed;
    }

    private Map<String, BigDecimal> validateDimensions(Map<String, BigDecimal> rawDimensions) {
        if (rawDimensions == null || rawDimensions.size() != REQUIRED_DIMENSIONS.size()
                || !rawDimensions.keySet().equals(REQUIRED_DIMENSIONS)) {
            throw new BadRequestException("Vui lòng đánh giá đầy đủ và chính xác 5 tiêu chí quy định");
        }

        Map<String, BigDecimal> normalized = new LinkedHashMap<>();
        for (String key : REQUIRED_DIMENSIONS) {
            BigDecimal val = rawDimensions.get(key);
            if (val == null) {
                throw new BadRequestException("Thiếu điểm đánh giá cho tiêu chí: " + key);
            }
            if (val.compareTo(MIN_RATING) < 0 || val.compareTo(MAX_RATING) > 0) {
                throw new BadRequestException("Điểm đánh giá phải nằm trong khoảng từ 0.0 đến 5.0");
            }
            BigDecimal scaledByTen = val.multiply(BigDecimal.TEN).stripTrailingZeros();
            if (scaledByTen.scale() > 0) {
                throw new BadRequestException("Điểm đánh giá chỉ hỗ trợ bước nhảy 0.1 (ví dụ: 2.1, 3.4)");
            }
            normalized.put(key, val.setScale(1, RoundingMode.UNNECESSARY));
        }
        return normalized;
    }
}
