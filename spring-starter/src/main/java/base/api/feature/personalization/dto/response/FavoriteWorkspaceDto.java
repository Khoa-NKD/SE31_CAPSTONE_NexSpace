package base.api.feature.personalization.dto.response;

import base.api.shared.enums.BookingConfirmationMode;
import base.api.shared.enums.WorkspaceCategory;
import lombok.Builder;
import lombok.Value;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * DTO bất biến đại diện cho một không gian làm việc trong danh sách yêu thích của khách hàng.
 */
@Value
@Builder
public class FavoriteWorkspaceDto {
    Long workspaceId;
    LocalDateTime favoritedAt;
    String name;
    WorkspaceCategory category;
    String district;
    String city;
    String address;
    BookingConfirmationMode bookingConfirmationMode;
    BigDecimal pricePerHour;
    Double rating;
    Long reviewsCount;
    String coverImageUrl;
}

