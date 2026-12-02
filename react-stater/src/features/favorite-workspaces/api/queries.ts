import { useEffect } from 'react';
import { queryOptions, useQuery } from '@tanstack/react-query';
import { ApiError } from '@/lib/api-client';
import { useAuthStore } from '@/features/auth/store/auth-store';
import { getUserRole } from '@/features/auth/utils/role-guard';
import { favoriteWorkspaceService } from './service';
import { useFavoritePendingStore } from '../store/favorite-pending-store';
import type { FavoriteListParams } from './types';

export const favoriteKeys = {
  all: (userId: number | null | undefined) => ['favorite-workspaces', userId ?? 'guest'] as const,
  ids: (userId: number | null | undefined) => [...favoriteKeys.all(userId), 'ids'] as const,
  lists: (userId: number | null | undefined) => [...favoriteKeys.all(userId), 'lists'] as const,
  list: (userId: number | null | undefined, params: FavoriteListParams = {}) =>
    [...favoriteKeys.lists(userId), params] as const
};

function shouldRetryFavoriteQuery(failureCount: number, error: unknown): boolean {
  if (error instanceof ApiError && [401, 403, 404].includes(error.status)) {
    return false;
  }
  return failureCount < 1;
}

export function myFavoriteIdsQueryOptions(userId: number | null | undefined, enabled: boolean) {
  return queryOptions({
    queryKey: favoriteKeys.ids(userId),
    queryFn: ({ signal }) => favoriteWorkspaceService.getMyFavoriteIds(signal),
    enabled,
    staleTime: 60 * 1000,
    retry: shouldRetryFavoriteQuery
  });
}

export function myFavoritesQueryOptions(
  userId: number | null | undefined,
  params: FavoriteListParams,
  enabled: boolean
) {
  return queryOptions({
    queryKey: favoriteKeys.list(userId, params),
    queryFn: ({ signal }) => favoriteWorkspaceService.getMyFavorites(params, signal),
    enabled,
    staleTime: 30 * 1000,
    retry: shouldRetryFavoriteQuery
  });
}

export function useCustomerFavoriteIdentity() {
  const isAuthenticated = useAuthStore((s) => s.isAuthenticated);
  const accessToken = useAuthStore((s) => s.accessToken);
  const user = useAuthStore((s) => s.user);
  const syncActiveUser = useFavoritePendingStore((s) => s.syncActiveUser);

  const userId = isAuthenticated && accessToken && user?.id ? user.id : null;
  const isCustomerRole = Boolean(userId && getUserRole(user) === 'USER');

  useEffect(() => {
    syncActiveUser(isCustomerRole ? userId : null);
  }, [isCustomerRole, userId, syncActiveUser]);

  return {
    isAuthenticated: Boolean(isAuthenticated && accessToken && user),
    accessToken,
    user,
    userId,
    isCustomerRole
  };
}

export function useMyFavoriteIdsQuery() {
  const { userId, isCustomerRole } = useCustomerFavoriteIdentity();
  return useQuery(myFavoriteIdsQueryOptions(userId, Boolean(userId && isCustomerRole)));
}

export function useMyFavoritesQuery(params: FavoriteListParams = {}) {
  const { userId, isCustomerRole } = useCustomerFavoriteIdentity();
  return useQuery(myFavoritesQueryOptions(userId, params, Boolean(userId && isCustomerRole)));
}

