import { apiClient } from '@/lib/api-client';
import type {
  FavoriteListParams,
  FavoriteListResponse,
  FavoriteToggleResponse
} from './types';

export const favoriteWorkspaceService = {
  async getMyFavorites(params: FavoriteListParams = {}, signal?: AbortSignal): Promise<FavoriteListResponse> {
    return apiClient.get<FavoriteListResponse>('/customer/favorites', {
      params: {
        page: params.page ?? 1,
        size: params.size ?? 12,
        sortBy: params.sortBy ?? 'createdAt',
        sortDir: params.sortDir ?? 'desc'
      },
      signal
    });
  },

  async getMyFavoriteIds(signal?: AbortSignal): Promise<number[]> {
    const result = await apiClient.get<number[]>('/customer/favorites/ids', { signal });
    return Array.isArray(result) ? result : [];
  },

  async addFavorite(workspaceId: number): Promise<FavoriteToggleResponse> {
    return apiClient.put<FavoriteToggleResponse>(
      `/customer/favorites/${encodeURIComponent(String(workspaceId))}`
    );
  },

  async removeFavorite(workspaceId: number): Promise<FavoriteToggleResponse> {
    return apiClient.delete<FavoriteToggleResponse>(
      `/customer/favorites/${encodeURIComponent(String(workspaceId))}`
    );
  }
};

