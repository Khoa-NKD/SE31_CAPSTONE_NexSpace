package base.api.feature.review.dto.request;

import jakarta.validation.constraints.NotBlank;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class FeedbackInfoRequestDto {

    @NotBlank(message = "Token đánh giá không được để trống")
    private String token;
}

