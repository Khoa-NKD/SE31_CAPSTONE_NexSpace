export { FavoriteHeartButton } from './components/favorite-heart-button';
export { MyFavoritesPage } from './components/my-favorites-page';
export {
  favoriteKeys,
  useCustomerFavoriteIdentity,
  useMyFavoriteIdsQuery,
  useMyFavoritesQuery
} from './api/queries';
export { useWorkspaceFavoriteControl } from './api/mutations';
export { favoriteWorkspaceService } from './api/service';
export type {
  FavoriteListParams,
  FavoriteListResponse,
  FavoriteToggleResponse,
  FavoriteWorkspaceItem
} from './api/types';

