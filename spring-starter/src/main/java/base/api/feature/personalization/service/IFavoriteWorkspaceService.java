package base.api.feature.personalization.service;

import base.api.feature.personalization.dto.response.FavoriteToggleResponseDto;
import base.api.feature.personalization.dto.response.FavoriteWorkspaceDto;
import base.api.shared.dto.PageRequestDTO;
import org.springframework.data.domain.Page;

import java.util.List;

public interface IFavoriteWorkspaceService {

    Page<FavoriteWorkspaceDto> getMyFavorites(Long customerId, PageRequestDTO pageRequest);

    List<Long> getMyFavoriteWorkspaceIds(Long customerId);

    FavoriteToggleResponseDto addFavorite(Long customerId, Long workspaceId);

    FavoriteToggleResponseDto removeFavorite(Long customerId, Long workspaceId);
}

