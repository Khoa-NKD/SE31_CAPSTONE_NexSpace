import type { Query, QueryClient } from '@tanstack/react-query';
import type { CanonicalWorkspace } from './types';

const channelName = 'nexspace-workspace-status-v1';
const storageKey = 'nexspace-workspace-status-signal-v1';
const sources = new WeakMap<QueryClient, string>();
const statusFields = [
  'status',
  'operatingStatus',
  'reviewStatus',
  'moderationStatus',
  'version',
  'updatedAt',
  'reviewedAt',
  'submittedAt',
  'isListingVisible',
  'isLive',
  'holidayClosure'
] as const;
const listKinds = new Set([
  'list',
  'public-list',
  'nearby',
  'featured',
  'suggestions',
  'admin-kpis',
  'search-calendar'
]);
const object = (value: unknown): value is Record<string, unknown> =>
  value !== null && typeof value === 'object' && !Array.isArray(value);

/** Only caches whose status or bookability depends on the changed workspace are refreshed. */
function affected(query: Query, id: string): boolean {
  const key = query.queryKey;
  if (key[0] === 'workspaces') {
    if (listKinds.has(String(key[1]))) return true;
    if (
      [
        'detail',
        'public-detail',
        'resource-detail',
        'operating-hours',
        'public-operating-hours'
      ].includes(String(key[1]))
    ) {
      return (
        String(key[2]) === id || (object(query.state.data) && String(query.state.data.id) === id)
      );
    }
  }
  if (key[0] === 'organizer-resources') return key[2] === 'workspaces' || String(key[2]) === id;
  if (key[0] === 'organizer-operations') return String(key[2]) === id;
  if (key[0] === 'public-floor-maps') return String(key[1]) === id;
  if (key[0] === 'bookings' && ['availability', 'calculate-price'].includes(String(key[1]))) {
    return String(key[2]) === id;
  }
  return key[0] === 'availability';
}

function mergeStatus(value: unknown, updated: CanonicalWorkspace): unknown {
  if (!object(value) || String(value.id) !== String(updated.id)) return value;
  if (
    typeof value.version === 'number' &&
    typeof updated.version === 'number' &&
    value.version > updated.version
  )
    return value;
  let next = value;
  for (const field of statusFields) {
    const incoming = updated[field];
    if (incoming !== undefined && !Object.is(value[field], incoming)) {
      if (next === value) next = { ...value };
      next[field] = incoming;
    }
  }
  return next;
}

/** Traverse only workspace collection envelopes, never child resources with potentially identical IDs. */
function patchWorkspaces(value: unknown, updated: CanonicalWorkspace): unknown {
  if (Array.isArray(value)) {
    const next = value.map((item) => patchWorkspaces(item, updated));
    return next.some((item, index) => item !== value[index]) ? next : value;
  }
  if (!object(value)) return value;
  const matched = mergeStatus(value, updated);
  if (matched !== value || value.id !== undefined) return matched;
  let next = value;
  for (const field of ['content', 'listObjects', 'pages', 'workspaces']) {
    if (!Array.isArray(value[field])) continue;
    const patched = patchWorkspaces(value[field], updated);
    if (patched !== value[field]) {
      if (next === value) next = { ...value };
      next[field] = patched;
    }
  }
  return next;
}

function sourceId(client: QueryClient): string {
  let source = sources.get(client);
  if (!source) {
    source =
      globalThis.crypto?.randomUUID?.() ?? `${Date.now()}-${Math.random().toString(36).slice(2)}`;
    sources.set(client, source);
  }
  return source;
}

function broadcast(client: QueryClient, id: string): void {
  if (typeof window === 'undefined') return;
  // Other tabs receive an identifier only and reload through their own authenticated API session.
  const signal = { type: 'workspace-status-changed', workspaceId: id, source: sourceId(client) };
  try {
    const channel = new BroadcastChannel(channelName);
    // oxlint-disable-next-line unicorn/require-post-message-target-origin -- BroadcastChannel is origin-scoped and accepts one argument.
    channel.postMessage(signal);
    channel.close();
    return;
  } catch {
    /* Storage events provide a fallback when BroadcastChannel is unavailable. */
  }
  try {
    window.localStorage.setItem(storageKey, JSON.stringify(signal));
    window.localStorage.removeItem(storageKey);
  } catch {
    /* A blocked browser storage API must not fail a successful server mutation. */
  }
}

/** Publish server-confirmed lifecycle fields immediately, preserving all cached detail data. */
export async function synchronizeWorkspaceStatus(
  client: QueryClient,
  updated: CanonicalWorkspace
): Promise<void> {
  const id = String(updated.id);
  const predicate = (query: Query) => affected(query, id);
  await client.cancelQueries({ predicate });
  for (const query of client.getQueryCache().findAll({ predicate })) {
    const key = query.queryKey;
    if (
      key[0] === 'workspaces' &&
      [
        'list',
        'public-list',
        'nearby',
        'featured',
        'suggestions',
        'detail',
        'public-detail'
      ].includes(String(key[1]))
    ) {
      client.setQueryData(key, (value: unknown) => patchWorkspaces(value, updated));
    } else if (key[0] === 'organizer-resources' && key[2] === 'workspaces') {
      client.setQueryData(key, (value: unknown) =>
        Array.isArray(value)
          ? value.map((item: unknown) =>
              object(item) && String(item.id) === id
                ? { ...item, status: String(updated.status).toUpperCase() }
                : item
            )
          : value
      );
    } else if (key[0] === 'organizer-resources' && String(key[2]) === id && key[3] === 'options') {
      client.setQueryData(key, (value: unknown) =>
        object(value) ? { ...value, workspaceStatus: String(updated.status).toUpperCase() } : value
      );
    }
  }
  void client.invalidateQueries({ predicate });
  broadcast(client, id);
}

/** One listener per browser QueryClient; no polling, private DTO broadcasts or server-side singleton. */
export function listenForWorkspaceStatusChanges(client: QueryClient): () => void {
  if (typeof window === 'undefined') return () => {};
  const browser = window;
  const ownSource = sourceId(client);
  const receive = (value: unknown) => {
    if (
      !object(value) ||
      value.type !== 'workspace-status-changed' ||
      value.source === ownSource ||
      typeof value.workspaceId !== 'string' ||
      !value.workspaceId ||
      value.workspaceId.length > 100
    )
      return;
    const id = value.workspaceId;
    const predicate = (query: Query) => affected(query, id);
    void client.cancelQueries({ predicate }).then(() => client.invalidateQueries({ predicate }));
  };
  let channel: BroadcastChannel | undefined;
  try {
    channel = new BroadcastChannel(channelName);
    channel.addEventListener('message', (event: MessageEvent<unknown>) => receive(event.data));
  } catch {
    /* The storage listener remains available when channels are blocked. */
  }
  const onStorage = (event: StorageEvent) => {
    if (event.key !== storageKey || !event.newValue || event.newValue.length > 512) return;
    try {
      receive(JSON.parse(event.newValue));
    } catch {
      /* Ignore unrelated or malformed signals. */
    }
  };
  browser.addEventListener('storage', onStorage);
  return () => {
    channel?.close();
    browser.removeEventListener('storage', onStorage);
  };
}
