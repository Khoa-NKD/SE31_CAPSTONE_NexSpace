package base.api.feature.review.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.util.Map;

@Getter
@Setter
public class SubmitFeedbackRequestDto {

    @NotBlank(message = "Token đánh giá không được để trống")
    private String token;

    @NotBlank(message = "Vui lòng nhập lời nhận xét về không gian làm việc")
    @Size(max = 2000, message = "Lời nhận xét không được vượt quá 2.000 ký tự")
    private String content;

    @NotNull(message = "Vui lòng đánh giá đầy đủ 5 tiêu chí")
    private Map<String, BigDecimal> dimensionRatings;
}

