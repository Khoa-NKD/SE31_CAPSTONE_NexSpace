package base.api.feature.review.controller;

import base.api.feature.review.dto.response.FeedbackInfoResponseDto;
import base.api.feature.review.dto.response.SubmitFeedbackResponseDto;
import base.api.feature.review.exception.FeedbackTokenException;
import base.api.feature.review.service.IPublicReviewService;
import base.api.shared.exception.GlobalExceptionHandler;
import base.api.shared.security.CurrentUserProvider;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.test.util.ReflectionTestUtils;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.math.BigDecimal;
import java.time.LocalDateTime;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@ExtendWith(MockitoExtension.class)
class PublicFeedbackControllerTest {

    private MockMvc mockMvc;

    @Mock
    private IPublicReviewService reviewService;

    @Mock
    private CurrentUserProvider currentUserProvider;

    @InjectMocks
    private PublicFeedbackController controller;

    @BeforeEach
    void setUp() {
        ReflectionTestUtils.setField(controller, "currentUserProvider", currentUserProvider);
        mockMvc = MockMvcBuilders.standaloneSetup(controller)
                .setControllerAdvice(new GlobalExceptionHandler())
                .build();
    }

    @Test
    @DisplayName("POST /api/v1/public/reviews/feedback-info - returns booking info")
    void getFeedbackInfo_success() throws Exception {
        when(currentUserProvider.getCurrentUserId()).thenReturn(10L);
        when(reviewService.getFeedbackInfo("abc-token", 10L)).thenReturn(
                FeedbackInfoResponseDto.builder()
                        .workspaceId(1L)
                        .workspaceName("NexSpace Hub")
                        .bookingCode("NX-001")
                        .alreadyReviewed(false)
                        .build()
        );

        mockMvc.perform(post("/api/v1/public/reviews/feedback-info")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"token\":\"abc-token\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.workspaceName").value("NexSpace Hub"))
                .andExpect(jsonPath("$.data.alreadyReviewed").value(false));
    }

    @Test
    @DisplayName("POST /api/v1/public/reviews/submit - returns decimal rating")
    void submitFeedback_success() throws Exception {
        when(currentUserProvider.getCurrentUserId()).thenReturn(10L);
        when(reviewService.submitFeedback(any(), eq(10L))).thenReturn(
                SubmitFeedbackResponseDto.builder()
                        .reviewId(42L)
                        .rating(new BigDecimal("4.3"))
                        .submittedAt(LocalDateTime.now())
                        .build()
        );

        mockMvc.perform(post("/api/v1/public/reviews/submit")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {
                                  "token": "abc-token",
                                  "content": "Rất hài lòng",
                                  "dimensionRatings": {
                                    "staffAttitude": 4.5,
                                    "facilities": 4.2,
                                    "quietness": 4.3,
                                    "cleanliness": 4.4,
                                    "spaceComfort": 4.1
                                  }
                                }
                                """))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.reviewId").value(42))
                .andExpect(jsonPath("$.data.rating").value(4.3));
    }

    @Test
    @DisplayName("POST /api/v1/public/reviews/feedback-info - expired token returns 410 GONE")
    void getFeedbackInfo_expiredToken() throws Exception {
        when(currentUserProvider.getCurrentUserId()).thenReturn(10L);
        when(reviewService.getFeedbackInfo("expired-token", 10L))
                .thenThrow(new FeedbackTokenException(HttpStatus.GONE, "TOKEN_EXPIRED", "Liên kết đã hết hạn"));

        mockMvc.perform(post("/api/v1/public/reviews/feedback-info")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"token\":\"expired-token\"}"))
                .andExpect(status().isGone())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.errors.code").value("TOKEN_EXPIRED"));
    }
}

