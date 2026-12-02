export type FavoriteHeartLifecycleState =
  | 'AUTH_INITIALIZING'
  | 'GUEST'
  | 'WRONG_ROLE'
  | 'LOADING'
  | 'QUERY_ERROR'
  | 'READY_FAVORITED'
  | 'READY_NOT_FAVORITED'
  | 'ADDING'
  | 'REMOVING';

export interface PendingFavoriteEntry {
  desiredFavorited: boolean;
  operationId: string;
  userId: number;
}

export interface PendingFavoriteState {
  pendingByKey: Record<string, PendingFavoriteEntry>;
  inFlightKeys: string[];
}

export function createInitialPendingFavoriteState(): PendingFavoriteState {
  return {
    pendingByKey: {},
    inFlightKeys: []
  };
}

export function parseNumericWorkspaceId(rawId: string | number | null | undefined): number | null {
  if (rawId === null || rawId === undefined) return null;
  if (typeof rawId === 'number') {
    return Number.isSafeInteger(rawId) && rawId > 0 ? rawId : null;
  }
  const trimmed = rawId.trim();
  if (!trimmed) return null;
  const cleaned = trimmed.toUpperCase().startsWith('WS-') ? trimmed.slice(3) : trimmed;
  if (!/^\d+$/.test(cleaned)) return null;
  const parsed = Number(cleaned);
  return Number.isSafeInteger(parsed) && parsed > 0 ? parsed : null;
}

export function makeFavoriteEntryKey(userId: number, workspaceId: number): string {
  return `${userId}:${workspaceId}`;
}

export function acquireFavoriteLock(
  state: PendingFavoriteState,
  userId: number,
  workspaceId: number,
  desiredFavorited: boolean,
  operationId: string
): { acquired: boolean; nextState: PendingFavoriteState } {
  const key = makeFavoriteEntryKey(userId, workspaceId);
  if (state.inFlightKeys.includes(key)) {
    return { acquired: false, nextState: state };
  }
  return {
    acquired: true,
    nextState: {
      pendingByKey: {
        ...state.pendingByKey,
        [key]: { desiredFavorited, operationId, userId }
      },
      inFlightKeys: [...state.inFlightKeys, key]
    }
  };
}

export function releaseFavoriteLock(
  state: PendingFavoriteState,
  userId: number,
  workspaceId: number,
  operationId: string
): PendingFavoriteState {
  const key = makeFavoriteEntryKey(userId, workspaceId);
  const existing = state.pendingByKey[key];
  if (!existing || existing.operationId !== operationId) {
    return state;
  }
  const { [key]: _removed, ...restPending } = state.pendingByKey;
  return {
    pendingByKey: restPending,
    inFlightKeys: state.inFlightKeys.filter((item) => item !== key)
  };
}

export function retainPendingForUser(
  state: PendingFavoriteState,
  activeUserId: number | null
): PendingFavoriteState {
  if (activeUserId === null) {
    return createInitialPendingFavoriteState();
  }
  const nextPending: Record<string, PendingFavoriteEntry> = {};
  const nextInFlight: string[] = [];
  for (const [key, entry] of Object.entries(state.pendingByKey)) {
    if (entry.userId === activeUserId) {
      nextPending[key] = entry;
      if (state.inFlightKeys.includes(key)) {
        nextInFlight.push(key);
      }
    }
  }
  return {
    pendingByKey: nextPending,
    inFlightKeys: nextInFlight
  };
}

export function resolveEffectiveFavorited(params: {
  userId: number | null;
  workspaceId: number | null;
  serverIds: number[] | undefined;
  pendingState: PendingFavoriteState;
}): boolean {
  const { userId, workspaceId, serverIds, pendingState } = params;
  if (userId === null || workspaceId === null) {
    return false;
  }
  const key = makeFavoriteEntryKey(userId, workspaceId);
  const pending = pendingState.pendingByKey[key];
  if (pending && pending.userId === userId) {
    return pending.desiredFavorited;
  }
  return Array.isArray(serverIds) ? serverIds.includes(workspaceId) : false;
}

export function resolveFavoriteLifecycleState(params: {
  isAuthenticated: boolean;
  isUserRole: boolean;
  userId: number | null;
  workspaceId: number | null;
  isLoadingIds: boolean;
  isIdsError: boolean;
  serverIds: number[] | undefined;
  pendingState: PendingFavoriteState;
}): FavoriteHeartLifecycleState {
  if (!params.isAuthenticated || params.userId === null) {
    return 'GUEST';
  }
  if (!params.isUserRole) {
    return 'WRONG_ROLE';
  }
  if (params.workspaceId !== null) {
    const key = makeFavoriteEntryKey(params.userId, params.workspaceId);
    const pending = params.pendingState.pendingByKey[key];
    if (pending && pending.userId === params.userId) {
      return pending.desiredFavorited ? 'ADDING' : 'REMOVING';
    }
  }
  if (params.isIdsError && params.serverIds === undefined) {
    return 'QUERY_ERROR';
  }
  if (params.isLoadingIds && params.serverIds === undefined) {
    return 'LOADING';
  }
  const isFav = resolveEffectiveFavorited({
    userId: params.userId,
    workspaceId: params.workspaceId,
    serverIds: params.serverIds,
    pendingState: params.pendingState
  });
  return isFav ? 'READY_FAVORITED' : 'READY_NOT_FAVORITED';
}

export function applyFavoriteIdMutation(
  currentIds: number[] | undefined,
  workspaceId: number,
  isFavorited: boolean
): number[] {
  const base = Array.isArray(currentIds) ? currentIds : [];
  if (isFavorited) {
    return base.includes(workspaceId) ? base : [workspaceId, ...base];
  }
  return base.filter((id) => id !== workspaceId);
}

export function computeCorrectedPageAfterRemoval(params: {
  currentPage: number;
  currentItemsCount: number;
  totalPages: number;
}): number {
  const { currentPage, currentItemsCount, totalPages } = params;
  if (currentPage <= 1) return 1;
  if (currentItemsCount === 0 && totalPages >= 1 && currentPage > totalPages) {
    return totalPages;
  }
  return currentPage;
}

export function isSameActiveSession(
  originUserId: number,
  originToken: string | null,
  currentAuth: { isAuthenticated: boolean; userId: number | null; accessToken: string | null }
): boolean {
  return (
    currentAuth.isAuthenticated &&
    currentAuth.userId === originUserId &&
    currentAuth.accessToken !== null &&
    currentAuth.accessToken === originToken
  );
}

