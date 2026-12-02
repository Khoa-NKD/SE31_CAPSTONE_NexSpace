import { useCallback } from 'react';
import { useQueryClient } from '@tanstack/react-query';
import { useRouter } from '@tanstack/react-router';
import { ApiError } from '@/lib/api-client';
import { toast } from '@/lib/toast';
import { useAuthStore } from '@/features/auth/store/auth-store';
import { useLanguage } from '@/features/landing/context/language-context';
import { favoriteWorkspaceService } from './service';
import { favoriteKeys, useCustomerFavoriteIdentity, useMyFavoriteIdsQuery } from './queries';
import { useFavoritePendingStore } from '../store/favorite-pending-store';
import {
  applyFavoriteIdMutation,
  isSameActiveSession,
  parseNumericWorkspaceId,
  resolveEffectiveFavorited,
  resolveFavoriteLifecycleState,
  type FavoriteHeartLifecycleState
} from '../store/favorite-state';

function createOperationId(): string {
  if (typeof globalThis.crypto !== 'undefined' && typeof globalThis.crypto.randomUUID === 'function') {
    return globalThis.crypto.randomUUID();
  }
  return `fav-${Date.now()}-${Math.random().toString(36).slice(2)}`;
}

export interface UseWorkspaceFavoriteControlOptions {
  onRemoved?: () => void;
}

export function useWorkspaceFavoriteControl(
  rawWorkspaceId: string | number | null | undefined,
  options?: UseWorkspaceFavoriteControlOptions
) {
  const { language } = useLanguage();
  const isVi = language === 'vi';
  const router = useRouter();
  const queryClient = useQueryClient();

  const { isAuthenticated, userId, isCustomerRole } = useCustomerFavoriteIdentity();
  const idsQuery = useMyFavoriteIdsQuery();
  const pendingByKey = useFavoritePendingStore((s) => s.pendingByKey);
  const inFlightKeys = useFavoritePendingStore((s) => s.inFlightKeys);
  const acquireLock = useFavoritePendingStore((s) => s.acquireLock);
  const releaseLock = useFavoritePendingStore((s) => s.releaseLock);

  const numericWorkspaceId = parseNumericWorkspaceId(rawWorkspaceId);
  const pendingState = { pendingByKey, inFlightKeys };

  const lifecycleState: FavoriteHeartLifecycleState = resolveFavoriteLifecycleState({
    isAuthenticated,
    isUserRole: isCustomerRole,
    userId,
    workspaceId: numericWorkspaceId,
    isLoadingIds: idsQuery.isLoading,
    isIdsError: idsQuery.isError,
    serverIds: idsQuery.data,
    pendingState
  });

  const isFavorited =
    lifecycleState === 'READY_FAVORITED' || lifecycleState === 'ADDING';
  const isPending = lifecycleState === 'ADDING' || lifecycleState === 'REMOVING';

  const toggleFavorite = useCallback(async () => {
    if (!isAuthenticated || userId === null) {
      toast.info(
        isVi
          ? 'Vui lòng đăng nhập để lưu không gian vào danh sách yêu thích'
          : 'Please sign in to save favorite workspaces'
      );
      const currentPath =
        typeof window !== 'undefined'
          ? `${window.location.pathname}${window.location.search}`
          : '/';
      void router.navigate({
        to: '/auth/sign-in',
        search: currentPath && !currentPath.startsWith('/auth/') ? { redirect: currentPath } : undefined
      });
      return;
    }

    if (!isCustomerRole) {
      toast.info(
        isVi
          ? 'Chức năng yêu thích chỉ áp dụng cho tài khoản Khách hàng'
          : 'Favorite workspaces are only available for customer accounts'
      );
      return;
    }

    if (numericWorkspaceId === null) {
      toast.error(isVi ? 'Mã không gian không hợp lệ' : 'Invalid workspace identifier');
      return;
    }

    if (idsQuery.isLoading && idsQuery.data === undefined) {
      return;
    }

    if (idsQuery.isError && idsQuery.data === undefined) {
      await idsQuery.refetch();
      return;
    }

    const originToken = useAuthStore.getState().accessToken;
    const originUserId = userId;
    const currentEffective = resolveEffectiveFavorited({
      userId: originUserId,
      workspaceId: numericWorkspaceId,
      serverIds: idsQuery.data,
      pendingState: useFavoritePendingStore.getState()
    });
    const desiredFavorited = !currentEffective;
    const operationId = createOperationId();

    const acquired = acquireLock(originUserId, numericWorkspaceId, desiredFavorited, operationId);
    if (!acquired) {
      return;
    }

    try {
      await queryClient.cancelQueries({ queryKey: favoriteKeys.ids(originUserId) });

      const response = desiredFavorited
        ? await favoriteWorkspaceService.addFavorite(numericWorkspaceId)
        : await favoriteWorkspaceService.removeFavorite(numericWorkspaceId);

      const authNow = useAuthStore.getState();
      if (
        !isSameActiveSession(originUserId, originToken, {
          isAuthenticated: authNow.isAuthenticated,
          userId: authNow.user?.id ?? null,
          accessToken: authNow.accessToken
        })
      ) {
        return;
      }

      const confirmedState = Boolean(response?.isFavorited);
      queryClient.setQueryData<number[]>(favoriteKeys.ids(originUserId), (prev) =>
        applyFavoriteIdMutation(prev, numericWorkspaceId, confirmedState)
      );
      void queryClient.invalidateQueries({ queryKey: favoriteKeys.lists(originUserId) });
      if (!confirmedState) {
        options?.onRemoved?.();
      }

      toast.success(
        confirmedState
          ? isVi
            ? 'Đã thêm vào danh sách yêu thích'
            : 'Added to your favorite workspaces'
          : isVi
            ? 'Đã bỏ khỏi danh sách yêu thích'
            : 'Removed from your favorite workspaces'
      );
    } catch (err: unknown) {
      const authNow = useAuthStore.getState();
      if (
        !isSameActiveSession(originUserId, originToken, {
          isAuthenticated: authNow.isAuthenticated,
          userId: authNow.user?.id ?? null,
          accessToken: authNow.accessToken
        })
      ) {
        return;
      }

      if (err instanceof ApiError) {
        if (err.status === 401) {
          return;
        }
        if (err.status === 404) {
          toast.error(
            isVi
              ? 'Không gian làm việc hiện không khả dụng'
              : 'This workspace is currently unavailable'
          );
        } else {
          const payload = err.data as { message?: string } | null;
          toast.error(
            payload?.message ||
              (isVi ? 'Không thể cập nhật yêu thích. Vui lòng thử lại.' : 'Failed to update favorite.')
          );
        }
      } else {
        // Mạng lỗi / timeout: đồng bộ lại trạng thái chuẩn từ server
        void queryClient.invalidateQueries({ queryKey: favoriteKeys.ids(originUserId) });
        toast.error(
          isVi
            ? 'Kết nối gián đoạn, đang đồng bộ lại trạng thái yêu thích'
            : 'Connection interrupted, syncing favorite state'
        );
      }
    } finally {
      releaseLock(originUserId, numericWorkspaceId, operationId);
    }
  }, [
    acquireLock,
    idsQuery,
    isAuthenticated,
    isCustomerRole,
    isVi,
    numericWorkspaceId,
    options,
    queryClient,
    releaseLock,
    router,
    userId
  ]);

  return {
    lifecycleState,
    isFavorited,
    isPending,
    isDisabled:
      numericWorkspaceId === null ||
      isPending ||
      (isAuthenticated && isCustomerRole && idsQuery.isLoading && idsQuery.data === undefined),
    toggleFavorite
  };
}
