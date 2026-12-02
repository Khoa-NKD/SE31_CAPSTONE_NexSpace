package base.api.feature.personalization.mapper;

import base.api.feature.personalization.dto.response.FavoriteWorkspaceDto;
import base.api.shared.entity.personalization.FavoriteWorkspaceModel;
import base.api.shared.entity.workspace.WorkspaceModel;

import java.math.BigDecimal;

/**
 * Mapper tĩnh độc lập cho FavoriteWorkspace, tránh chạm các lazy association không cần thiết.
 */
public final class FavoriteWorkspaceMapper {

    private FavoriteWorkspaceMapper() {
    }

    public static FavoriteWorkspaceDto toDto(
            FavoriteWorkspaceModel model,
            BigDecimal pricePerHour,
            Double rating,
            Long reviewsCount,
            String coverImageUrl) {
        if (model == null || model.getWorkspace() == null) {
            return null;
        }
        WorkspaceModel workspace = model.getWorkspace();
        return FavoriteWorkspaceDto.builder()
                .workspaceId(workspace.getId())
                .favoritedAt(model.getCreatedAt())
                .name(workspace.getName())
                .category(workspace.getCategory())
                .district(workspace.getDistrict())
                .city(workspace.getCity())
                .address(workspace.getAddress())
                .bookingConfirmationMode(workspace.getBookingConfirmationMode())
                .pricePerHour(pricePerHour)
                .rating(rating)
                .reviewsCount(reviewsCount != null ? reviewsCount : 0L)
                .coverImageUrl(coverImageUrl)
                .build();
    }
}

