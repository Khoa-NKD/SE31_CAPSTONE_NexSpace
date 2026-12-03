package base.api.feature.review.dto.response;

import lombok.Builder;
import lombok.Value;

import java.time.LocalDateTime;

@Value
@Builder
public class FeedbackInfoResponseDto {
    Long workspaceId;
    String workspaceName;
    String resourceName;
    String bookingCode;
    LocalDateTime startTime;
    LocalDateTime endTime;
    boolean alreadyReviewed;
}

