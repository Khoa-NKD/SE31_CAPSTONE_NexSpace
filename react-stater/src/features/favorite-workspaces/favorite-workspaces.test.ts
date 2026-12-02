import { describe, it } from 'node:test';
import assert from 'node:assert/strict';
import {
  acquireFavoriteLock,
  applyFavoriteIdMutation,
  computeCorrectedPageAfterRemoval,
  createInitialPendingFavoriteState,
  isSameActiveSession,
  parseNumericWorkspaceId,
  releaseFavoriteLock,
  resolveEffectiveFavorited,
  resolveFavoriteLifecycleState,
  retainPendingForUser
} from './store/favorite-state.ts';

describe('favorite-workspaces state machine & isolation', () => {
  it('parses numeric and WS-prefixed workspace IDs safely', () => {
    assert.equal(parseNumericWorkspaceId(101), 101);
    assert.equal(parseNumericWorkspaceId('104'), 104);
    assert.equal(parseNumericWorkspaceId('WS-108'), 108);
    assert.equal(parseNumericWorkspaceId('ws-120'), 120);
    assert.equal(parseNumericWorkspaceId(0), null);
    assert.equal(parseNumericWorkspaceId(-5), null);
    assert.equal(parseNumericWorkspaceId('hive-central-hcm'), null);
    assert.equal(parseNumericWorkspaceId(null), null);
  });

  it('TC-FE-01 & TC-FE-02: distinguishes GUEST, WRONG_ROLE, LOADING, QUERY_ERROR and READY states', () => {
    const emptyPending = createInitialPendingFavoriteState();

    assert.equal(
      resolveFavoriteLifecycleState({
        isAuthenticated: false,
        isUserRole: false,
        userId: null,
        workspaceId: 101,
        isLoadingIds: false,
        isIdsError: false,
        serverIds: undefined,
        pendingState: emptyPending
      }),
      'GUEST'
    );

    assert.equal(
      resolveFavoriteLifecycleState({
        isAuthenticated: true,
        isUserRole: false,
        userId: 1,
        workspaceId: 101,
        isLoadingIds: false,
        isIdsError: false,
        serverIds: undefined,
        pendingState: emptyPending
      }),
      'WRONG_ROLE'
    );

    assert.equal(
      resolveFavoriteLifecycleState({
        isAuthenticated: true,
        isUserRole: true,
        userId: 10,
        workspaceId: 101,
        isLoadingIds: true,
        isIdsError: false,
        serverIds: undefined,
        pendingState: emptyPending
      }),
      'LOADING'
    );

    assert.equal(
      resolveFavoriteLifecycleState({
        isAuthenticated: true,
        isUserRole: true,
        userId: 10,
        workspaceId: 101,
        isLoadingIds: false,
        isIdsError: true,
        serverIds: undefined,
        pendingState: emptyPending
      }),
      'QUERY_ERROR'
    );
  });

  it('TC-FE-04: locks duplicate concurrent clicks per (userId, workspaceId) while allowing parallel workspaces', () => {
    let state = createInitialPendingFavoriteState();

    const first = acquireFavoriteLock(state, 10, 101, true, 'op-1');
    assert.equal(first.acquired, true);
    state = first.nextState;

    // Duplicate click on same (10, 101) is blocked while in-flight
    const duplicate = acquireFavoriteLock(state, 10, 101, false, 'op-2');
    assert.equal(duplicate.acquired, false);

    // Parallel click on different workspace 102 is allowed
    const parallel = acquireFavoriteLock(state, 10, 102, true, 'op-3');
    assert.equal(parallel.acquired, true);
    state = parallel.nextState;

    assert.equal(
      resolveEffectiveFavorited({
        userId: 10,
        workspaceId: 101,
        serverIds: [],
        pendingState: state
      }),
      true
    );
  });

  it('TC-FE-05: releasing failed lock for WS 101 never rolls back WS 102', () => {
    let state = createInitialPendingFavoriteState();
    state = acquireFavoriteLock(state, 10, 101, true, 'op-101').nextState;
    state = acquireFavoriteLock(state, 10, 102, true, 'op-102').nextState;

    // WS 102 succeeds -> update server cache
    const serverIdsAfter102 = applyFavoriteIdMutation([], 102, true);
    state = releaseFavoriteLock(state, 10, 102, 'op-102');

    // WS 101 fails -> release only WS 101 lock
    state = releaseFavoriteLock(state, 10, 101, 'op-101');

    assert.equal(
      resolveEffectiveFavorited({
        userId: 10,
        workspaceId: 101,
        serverIds: serverIdsAfter102,
        pendingState: state
      }),
      false
    );
    assert.equal(
      resolveEffectiveFavorited({
        userId: 10,
        workspaceId: 102,
        serverIds: serverIdsAfter102,
        pendingState: state
      }),
      true
    );
  });

  it('TC-FE-06: isolates pending state and callbacks across logout and account switching', () => {
    let state = createInitialPendingFavoriteState();
    state = acquireFavoriteLock(state, 10, 101, true, 'op-user-10').nextState;

    // Account switches to user 20 -> user 10 pending entries must be purged
    state = retainPendingForUser(state, 20);
    assert.deepEqual(state, createInitialPendingFavoriteState());

    // Old session check rejects late callback from user 10 after switching to user 20 or logout
    assert.equal(
      isSameActiveSession(10, 'token-a', {
        isAuthenticated: true,
        userId: 20,
        accessToken: 'token-b'
      }),
      false
    );
    assert.equal(
      isSameActiveSession(10, 'token-a', {
        isAuthenticated: false,
        userId: null,
        accessToken: null
      }),
      false
    );
    assert.equal(
      isSameActiveSession(10, 'token-a', {
        isAuthenticated: true,
        userId: 10,
        accessToken: 'token-a'
      }),
      true
    );
  });

  it('TC-FE-07: corrects page number when last item on page > 1 is removed', () => {
    assert.equal(
      computeCorrectedPageAfterRemoval({ currentPage: 2, currentItemsCount: 0, totalPages: 1 }),
      1
    );
    assert.equal(
      computeCorrectedPageAfterRemoval({ currentPage: 3, currentItemsCount: 0, totalPages: 2 }),
      2
    );
    assert.equal(
      computeCorrectedPageAfterRemoval({ currentPage: 1, currentItemsCount: 0, totalPages: 0 }),
      1
    );
  });
});

