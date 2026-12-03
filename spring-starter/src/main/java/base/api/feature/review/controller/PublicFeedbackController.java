package base.api.feature.review.controller;

import base.api.feature.review.dto.request.FeedbackInfoRequestDto;
import base.api.feature.review.dto.request.SubmitFeedbackRequestDto;
import base.api.feature.review.dto.response.FeedbackInfoResponseDto;
import base.api.feature.review.dto.response.SubmitFeedbackResponseDto;
import base.api.feature.review.exception.FeedbackTokenException;
import base.api.feature.review.service.IPublicReviewService;
import base.api.shared.base.BaseAPIController;
import base.api.shared.dto.ApiResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping({"/api/v1/public/reviews", "/api/public/reviews"})
@RequiredArgsConstructor
@Validated
@Tag(name = "Public Feedback Submission", description = "API nhận đánh giá không gian làm việc từ Gmail (yêu cầu đúng tài khoản đặt chỗ)")
public class PublicFeedbackController extends BaseAPIController {

    private final IPublicReviewService reviewService;

    @PostMapping("/feedback-info")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Lấy thông tin đơn đặt chỗ từ token đánh giá trong Gmail")
    public ResponseEntity<ApiResponse<FeedbackInfoResponseDto>> getFeedbackInfo(
            @Valid @RequestBody FeedbackInfoRequestDto request) {
        Long currentUserId = getCurrentUserId();
        FeedbackInfoResponseDto info = reviewService.getFeedbackInfo(request.getToken(), currentUserId);
        return success(info, "Lấy thông tin đánh giá thành công");
    }

    @PostMapping("/submit")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Gửi đánh giá 5 tiêu chí và lời nhận xét qua token từ Gmail")
    public ResponseEntity<ApiResponse<SubmitFeedbackResponseDto>> submitFeedback(
            @Valid @RequestBody SubmitFeedbackRequestDto request) {
        Long currentUserId = getCurrentUserId();
        SubmitFeedbackResponseDto result = reviewService.submitFeedback(request, currentUserId);
        return success(result, "Cảm ơn bạn đã gửi đánh giá");
    }

    @ExceptionHandler(FeedbackTokenException.class)
    public ResponseEntity<ApiResponse<Void>> handleFeedbackTokenException(FeedbackTokenException ex) {
        ApiResponse<Void> body = ApiResponse.<Void>builder()
                .success(false)
                .statusCode(ex.getStatus().value())
                .message(ex.getMessage())
                .errors(Map.of("code", ex.getErrorCode()))
                .build();
        return ResponseEntity.status(ex.getStatus()).body(body);
    }
}
