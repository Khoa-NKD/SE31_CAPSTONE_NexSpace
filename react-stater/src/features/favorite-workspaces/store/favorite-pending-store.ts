import { create } from 'zustand';
import {
  acquireFavoriteLock,
  createInitialPendingFavoriteState,
  releaseFavoriteLock,
  retainPendingForUser,
  type PendingFavoriteState
} from './favorite-state';

interface FavoritePendingStore extends PendingFavoriteState {
  acquireLock: (
    userId: number,
    workspaceId: number,
    desiredFavorited: boolean,
    operationId: string
  ) => boolean;
  releaseLock: (userId: number, workspaceId: number, operationId: string) => void;
  syncActiveUser: (activeUserId: number | null) => void;
}

export const useFavoritePendingStore = create<FavoritePendingStore>((set, get) => ({
  ...createInitialPendingFavoriteState(),

  acquireLock: (userId, workspaceId, desiredFavorited, operationId) => {
    const current: PendingFavoriteState = {
      pendingByKey: get().pendingByKey,
      inFlightKeys: get().inFlightKeys
    };
    const { acquired, nextState } = acquireFavoriteLock(
      current,
      userId,
      workspaceId,
      desiredFavorited,
      operationId
    );
    if (acquired) {
      set(nextState);
    }
    return acquired;
  },

  releaseLock: (userId, workspaceId, operationId) => {
    set((state) => releaseFavoriteLock(state, userId, workspaceId, operationId));
  },

  syncActiveUser: (activeUserId) => {
    set((state) => retainPendingForUser(state, activeUserId));
  }
}));

