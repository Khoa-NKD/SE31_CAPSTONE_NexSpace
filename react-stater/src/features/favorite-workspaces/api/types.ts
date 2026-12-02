export interface FavoriteWorkspaceItem {
  workspaceId: number;
  favoritedAt: string | null;
  name: string;
  category: string;
  district: string | null;
  city: string | null;
  address: string | null;
  bookingConfirmationMode: 'INSTANT' | 'MANUAL_APPROVAL' | string;
  pricePerHour: number | null;
  rating: number | null;
  reviewsCount: number;
  coverImageUrl: string | null;
}

export interface FavoriteToggleResponse {
  workspaceId: number;
  isFavorited: boolean;
  favoritedAt: string | null;
}

export interface FavoriteListParams {
  page?: number;
  size?: number;
  sortBy?: 'createdAt' | 'workspaceName';
  sortDir?: 'asc' | 'desc';
}

export interface FavoriteListResponse {
  listObjects?: FavoriteWorkspaceItem[];
  content?: FavoriteWorkspaceItem[];
  pageNumber?: number;
  page?: number;
  pageSize?: number;
  size?: number;
  totalRecords?: number;
  totalElements?: number;
  totalPages?: number;
  hasNext?: boolean;
  hasPrevious?: boolean;
}

