package base.api.feature.personalization.dto.response;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Builder;
import lombok.Value;

import java.time.LocalDateTime;

/**
 * DTO phản hồi kết quả thao tác thêm hoặc bỏ yêu thích một không gian làm việc.
 */
@Value
@Builder
public class FavoriteToggleResponseDto {
    Long workspaceId;

    @JsonProperty("isFavorited")
    Boolean isFavorited;

    LocalDateTime favoritedAt;
}

