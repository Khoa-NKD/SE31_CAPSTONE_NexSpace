package base.api.feature.review.service;

import base.api.feature.review.dto.request.SubmitFeedbackRequestDto;
import base.api.feature.review.dto.response.FeedbackInfoResponseDto;
import base.api.feature.review.dto.response.ReviewSummaryResponseDto;
import base.api.feature.review.dto.response.SubmitFeedbackResponseDto;

public interface IPublicReviewService {
    ReviewSummaryResponseDto getWorkspaceReviews(Long workspaceId, Long resourceId, Long currentUserId);
    boolean toggleHelpfulReaction(Long reviewId, Long customerId);
    FeedbackInfoResponseDto getFeedbackInfo(String rawToken, Long currentUserId);
    SubmitFeedbackResponseDto submitFeedback(SubmitFeedbackRequestDto request, Long currentUserId);
}
