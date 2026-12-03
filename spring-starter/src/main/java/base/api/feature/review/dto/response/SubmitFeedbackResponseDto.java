package base.api.feature.review.dto.response;

import lombok.Builder;
import lombok.Value;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Value
@Builder
public class SubmitFeedbackResponseDto {
    Long reviewId;
    BigDecimal rating;
    LocalDateTime submittedAt;
}

