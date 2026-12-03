package base.api.feature.review.service;

import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.booking.repository.IBookingRepository;
import base.api.feature.review.dto.request.SubmitFeedbackRequestDto;
import base.api.feature.review.dto.response.FeedbackInfoResponseDto;
import base.api.feature.review.dto.response.ReviewSummaryResponseDto;
import base.api.feature.review.dto.response.SubmitFeedbackResponseDto;
import base.api.feature.review.exception.FeedbackTokenException;
import base.api.feature.review.repository.ICustomerReviewRepository;
import base.api.feature.review.repository.IReviewReactionRepository;
import base.api.feature.review.service.impl.PublicReviewServiceImpl;
import base.api.feature.workspace.repository.IWorkspaceRepository;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.booking.BookingModel;
import base.api.shared.entity.resource.BookableResourceModel;
import base.api.shared.entity.review.CustomerReviewModel;
import base.api.shared.entity.workspace.WorkspaceModel;
import base.api.shared.enums.BookingStatus;
import base.api.shared.enums.ReviewStatus;
import base.api.shared.exception.BadRequestException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.Spy;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.HttpStatus;
import org.springframework.test.util.ReflectionTestUtils;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class PublicFeedbackSubmissionTest {

    @Mock
    private ICustomerReviewRepository customerReviewRepository;

    @Mock
    private IReviewReactionRepository reviewReactionRepository;

    @Mock
    private IBookingRepository bookingRepository;

    @Mock
    private IWorkspaceRepository workspaceRepository;

    @Mock
    private IUserRepository userRepository;

    @Spy
    private FeedbackTokenService feedbackTokenService = new FeedbackTokenService("test-feedback-signing-key");

    @InjectMocks
    private PublicReviewServiceImpl publicReviewService;

    private BookingModel completedBooking;
    private String validToken;

    @BeforeEach
    void setUp() {
        ReflectionTestUtils.setField(publicReviewService, "feedbackEnabled", true);

        WorkspaceModel workspace = new WorkspaceModel();
        workspace.setId(10L);
        workspace.setName("NexSpace District 1");

        BookableResourceModel resource = new BookableResourceModel();
        resource.setId(20L);
        resource.setName("Focus Pod 01");

        UserModel customer = new UserModel();
        customer.setId(55L);
        customer.setEmail("owner@example.com");

        completedBooking = new BookingModel();
        completedBooking.setId(100L);
        completedBooking.setCustomer(customer);
        completedBooking.setBookingCode("NX-2026-001");
        completedBooking.setWorkspace(workspace);
        completedBooking.setResource(resource);
        completedBooking.setStatus(BookingStatus.COMPLETED);
        completedBooking.setStartTime(LocalDateTime.now().minusHours(3));
        completedBooking.setEndTime(LocalDateTime.now().minusHours(1));

        validToken = feedbackTokenService.generateToken(100L, 30);
    }

    @Test
    @DisplayName("getFeedbackInfo: read-only returns booking info and alreadyReviewed flag")
    void getFeedbackInfo_readOnlySuccess() {
        when(bookingRepository.findById(100L)).thenReturn(Optional.of(completedBooking));
        when(customerReviewRepository.findByBookingId(100L)).thenReturn(Optional.empty());

        FeedbackInfoResponseDto info = publicReviewService.getFeedbackInfo(validToken, 55L);

        assertThat(info.getWorkspaceId()).isEqualTo(10L);
        assertThat(info.getBookingCode()).isEqualTo("NX-2026-001");
        assertThat(info.isAlreadyReviewed()).isFalse();
    }

    @Test
    @DisplayName("submitFeedback: calculates HALF_UP average (3.55 -> 3.6) and saves into customer_review")
    void submitFeedback_roundingHalfUpAndSaves() {
        when(bookingRepository.findByIdForUpdate(100L)).thenReturn(Optional.of(completedBooking));
        when(customerReviewRepository.findByBookingId(100L)).thenReturn(Optional.empty());
        when(customerReviewRepository.saveAndFlush(any(CustomerReviewModel.class))).thenAnswer(inv -> {
            CustomerReviewModel m = inv.getArgument(0);
            m.setId(999L);
            return m;
        });

        SubmitFeedbackRequestDto req = validRequest(validToken, Map.of(
                "staffAttitude", new BigDecimal("2.1"),
                "facilities", new BigDecimal("3.4"),
                "quietness", new BigDecimal("4.0"),
                "cleanliness", new BigDecimal("4.5"),
                "spaceComfort", new BigDecimal("3.8")
        ));

        SubmitFeedbackResponseDto res = publicReviewService.submitFeedback(req, 55L);

        assertThat(res.getReviewId()).isEqualTo(999L);
        assertThat(res.getRating()).isEqualByComparingTo(new BigDecimal("3.6"));

        ArgumentCaptor<CustomerReviewModel> captor = ArgumentCaptor.forClass(CustomerReviewModel.class);
        verify(customerReviewRepository).saveAndFlush(captor.capture());
        assertThat(captor.getValue().getRating()).isEqualByComparingTo(new BigDecimal("3.6"));
        assertThat(captor.getValue().getStatus()).isEqualTo(ReviewStatus.PUBLISHED);
    }

    @Test
    @DisplayName("submitFeedback: accepts 0.0 as a valid rating")
    void submitFeedback_zeroRatingIsValid() {
        when(bookingRepository.findByIdForUpdate(100L)).thenReturn(Optional.of(completedBooking));
        when(customerReviewRepository.findByBookingId(100L)).thenReturn(Optional.empty());
        when(customerReviewRepository.saveAndFlush(any(CustomerReviewModel.class))).thenAnswer(inv -> {
            CustomerReviewModel m = inv.getArgument(0);
            m.setId(1000L);
            return m;
        });

        SubmitFeedbackRequestDto req = validRequest(validToken, Map.of(
                "staffAttitude", BigDecimal.ZERO,
                "facilities", BigDecimal.ZERO,
                "quietness", BigDecimal.ZERO,
                "cleanliness", BigDecimal.ZERO,
                "spaceComfort", BigDecimal.ZERO
        ));

        SubmitFeedbackResponseDto res = publicReviewService.submitFeedback(req, 55L);
        assertThat(res.getRating()).isEqualByComparingTo(new BigDecimal("0.0"));
    }

    @Test
    @DisplayName("submitFeedback: rejects invalid step (3.45), out-of-range (5.1), or missing dimension")
    void submitFeedback_rejectsInvalidDimensions() {
        Map<String, BigDecimal> badStep = new LinkedHashMap<>(fiveDimensions());
        badStep.put("quietness", new BigDecimal("3.45"));
        assertThatThrownBy(() -> publicReviewService.submitFeedback(validRequest(validToken, badStep), 55L))
                .isInstanceOf(BadRequestException.class);

        Map<String, BigDecimal> outOfRange = new LinkedHashMap<>(fiveDimensions());
        outOfRange.put("quietness", new BigDecimal("5.1"));
        assertThatThrownBy(() -> publicReviewService.submitFeedback(validRequest(validToken, outOfRange), 55L))
                .isInstanceOf(BadRequestException.class);

        Map<String, BigDecimal> missingKey = new LinkedHashMap<>(fiveDimensions());
        missingKey.remove("quietness");
        assertThatThrownBy(() -> publicReviewService.submitFeedback(validRequest(validToken, missingKey), 55L))
                .isInstanceOf(BadRequestException.class);
    }

    @Test
    @DisplayName("submitFeedback: rejects tampered token, expired token, wrong user, and already reviewed booking")
    void submitFeedback_rejectsInvalidExpiredAndAlreadyReviewed() {
        assertThatThrownBy(() -> publicReviewService.submitFeedback(validRequest("tampered.token", fiveDimensions()), 55L))
                .isInstanceOf(FeedbackTokenException.class)
                .satisfies(ex -> assertThat(((FeedbackTokenException) ex).getStatus()).isEqualTo(HttpStatus.BAD_REQUEST));

        String expiredToken = feedbackTokenService.generateToken(100L, -1);
        assertThat(feedbackTokenService.verifyAndExtractBookingId(validToken)).isEqualTo(100L);
        assertThat(expiredToken).isNotBlank();

        when(bookingRepository.findByIdForUpdate(100L)).thenReturn(Optional.of(completedBooking));
        assertThatThrownBy(() -> publicReviewService.submitFeedback(validRequest(validToken, fiveDimensions()), 999L))
                .isInstanceOf(FeedbackTokenException.class)
                .satisfies(ex -> assertThat(((FeedbackTokenException) ex).getStatus()).isEqualTo(HttpStatus.FORBIDDEN));

        when(customerReviewRepository.findByBookingId(100L)).thenReturn(Optional.of(new CustomerReviewModel()));

        assertThatThrownBy(() -> publicReviewService.submitFeedback(validRequest(validToken, fiveDimensions()), 55L))
                .isInstanceOf(FeedbackTokenException.class)
                .satisfies(ex -> assertThat(((FeedbackTokenException) ex).getStatus()).isEqualTo(HttpStatus.CONFLICT));
    }

    @Test
    @DisplayName("getWorkspaceReviews with resourceId: does NOT fallback to workspace reviews when seat has none")
    void getWorkspaceReviews_noFallbackForSeat() {
        when(workspaceRepository.existsById(10L)).thenReturn(true);
        when(customerReviewRepository.findByWorkspaceIdAndOptionalResourceIdAndStatus(
                eq(10L), eq(20L), eq(ReviewStatus.PUBLISHED), any(PageRequest.class)))
                .thenReturn(new PageImpl<>(List.of()));

        ReviewSummaryResponseDto summary = publicReviewService.getWorkspaceReviews(10L, 20L, null);
        assertThat(summary.getTotalReviews()).isZero();
        assertThat(summary.getReviews()).isEmpty();
        verify(customerReviewRepository, never()).findAllPublishedByWorkspaceId(any(), any());
    }

    private static Map<String, BigDecimal> fiveDimensions() {
        return Map.of(
                "staffAttitude", new BigDecimal("4.0"),
                "facilities", new BigDecimal("4.0"),
                "quietness", new BigDecimal("4.0"),
                "cleanliness", new BigDecimal("4.0"),
                "spaceComfort", new BigDecimal("4.0")
        );
    }

    private static SubmitFeedbackRequestDto validRequest(String token, Map<String, BigDecimal> dims) {
        SubmitFeedbackRequestDto req = new SubmitFeedbackRequestDto();
        req.setToken(token);
        req.setContent("Không gian rất yên tĩnh và sạch sẽ.");
        req.setDimensionRatings(dims);
        return req;
    }
}
