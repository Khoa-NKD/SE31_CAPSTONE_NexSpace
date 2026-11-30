import test from 'node:test';
import assert from 'node:assert/strict';
import { QueryClient, QueryObserver } from '@tanstack/react-query';
import {
  synchronizeWorkspaceStatus,
  listenForWorkspaceStatusChanges
} from '../../src/features/workspaces/api/status-sync.ts';
import type { CanonicalWorkspace } from '../../src/features/workspaces/api/types.ts';

const updated = (version = 2) =>
  ({
    id: '18',
    status: 'draft',
    operatingStatus: 'Inactive',
    version,
    isListingVisible: false,
    updatedAt: '2026-12-01T02:00:00Z',
    reviewFeedback: 'This private field must not be copied to public caches.'
  }) as CanonicalWorkspace;
const makeClient = () =>
  new QueryClient({
    defaultOptions: { queries: { retry: false, gcTime: Infinity, staleTime: Infinity } }
  });
const flush = () => new Promise<void>((resolve) => setImmediate(resolve));

test('updates real detail keys including role options and preserves fields absent from lifecycle responses', async (t) => {
  const client = makeClient();
  t.after(() => client.clear());
  const detailKey = ['workspaces', 'detail', '18', { role: 'Organizer' }];
  const publicKey = ['workspaces', 'public-detail', 'workspace-alias'];
  const original = {
    id: 18,
    status: 'active',
    version: 1,
    name: 'Test workspace',
    operatingHours: [{ is24Hours: true }],
    media: [{ id: 18, status: 'PUBLISHED' }]
  };
  client.setQueryData(detailKey, original);
  client.setQueryData(publicKey, original);
  await synchronizeWorkspaceStatus(client, updated());
  for (const key of [detailKey, publicKey]) {
    const result = client.getQueryData<typeof original>(key)!;
    assert.equal(result.status, 'draft');
    assert.equal(result.version, 2);
    assert.equal(result.name, original.name);
    assert.deepEqual(result.operatingHours, original.operatingHours);
    assert.equal(result.media[0].status, 'PUBLISHED');
    assert.equal(Object.hasOwn(result, 'reviewFeedback'), false);
  }
  assert.equal(client.getQueryData(['workspaces', 'detail', '18']), undefined);
});

test('patches cached pages, suggestions, selectors and resource permissions without touching other workspace IDs', async (t) => {
  const client = makeClient();
  t.after(() => client.clear());
  const first = { id: '18', status: 'active', version: 1 };
  const other = { id: '19', status: 'active', version: 1 };
  const pageKey = ['workspaces', 'list', { page: 1 }];
  const infiniteKey = ['workspaces', 'public-list', { city: 'test' }];
  client.setQueryData(pageKey, {
    content: [first, other],
    listObjects: [first, other],
    totalElements: 2
  });
  client.setQueryData(infiniteKey, { pages: [{ content: [first, other] }], pageParams: [1] });
  client.setQueryData(['workspaces', 'suggestions', 'test'], {
    workspaces: [first, other],
    locations: [{ id: 18, status: 'UNCHANGED' }]
  });
  client.setQueryData(['organizer-resources', 9, 'workspaces'], [first, other]);
  client.setQueryData(['organizer-resources', 9, 18, 'options'], {
    workspaceId: 18,
    workspaceStatus: 'ACTIVE',
    floors: [{ id: 18, status: 'PUBLISHED' }]
  });
  client.setQueryData(['organizer-resources', 9, 19, 'options'], {
    workspaceId: 19,
    workspaceStatus: 'ACTIVE'
  });
  client.setQueryData(['auth', 'me'], { id: 18, status: 'ACTIVE' });
  client.setQueryData(['bookings', 'availability', 18, 1], []);
  client.setQueryData(['bookings', 'availability', 19, 1], []);
  await synchronizeWorkspaceStatus(client, updated());
  const page = client.getQueryData<{
    content: (typeof first)[];
    listObjects: (typeof first)[];
    totalElements: number;
  }>(pageKey)!;
  assert.equal(page.content[0].status, 'draft');
  assert.equal(page.listObjects[0].version, 2);
  assert.equal(page.content[1], other);
  assert.equal(page.totalElements, 2);
  assert.equal(client.getQueryData<any>(infiniteKey).pages[0].content[0].status, 'draft');
  assert.equal(
    client.getQueryData<any>(['workspaces', 'suggestions', 'test']).locations[0].status,
    'UNCHANGED'
  );
  assert.equal(
    client.getQueryData<any>(['organizer-resources', 9, 'workspaces'])[0].status,
    'DRAFT'
  );
  assert.equal(
    client.getQueryData<any>(['organizer-resources', 9, 18, 'options']).workspaceStatus,
    'DRAFT'
  );
  assert.equal(
    client.getQueryData<any>(['organizer-resources', 9, 18, 'options']).floors[0].status,
    'PUBLISHED'
  );
  assert.equal(
    client.getQueryState(['organizer-resources', 9, 19, 'options'])?.isInvalidated,
    false
  );
  assert.equal(client.getQueryState(['auth', 'me'])?.isInvalidated, false);
  assert.equal(client.getQueryState(['bookings', 'availability', 18, 1])?.isInvalidated, true);
  assert.equal(client.getQueryState(['bookings', 'availability', 19, 1])?.isInvalidated, false);
});

test('an older mutation result cannot downgrade a newer cached workspace version', async (t) => {
  const client = makeClient();
  t.after(() => client.clear());
  const key = ['workspaces', 'detail', '18', undefined];
  client.setQueryData(key, { id: '18', status: 'maintenance', version: 4 });
  await synchronizeWorkspaceStatus(client, updated(3));
  assert.equal(client.getQueryData<any>(key).status, 'maintenance');
  assert.equal(client.getQueryData<any>(key).version, 4);
});

test('a stale in-flight read cannot overwrite the server-confirmed state after synchronization', async (t) => {
  const client = makeClient();
  t.after(() => client.clear());
  const key = ['workspaces', 'detail', '18', { role: 'Organizer' }];
  const old = { id: '18', status: 'active', version: 1 };
  client.setQueryData(key, old);
  let resolve!: (value: typeof old) => void;
  const lateResponse = new Promise<typeof old>((done) => {
    resolve = done;
  });
  const pending = client
    .fetchQuery({ queryKey: key, staleTime: 0, queryFn: () => lateResponse })
    .catch(() => undefined);
  await synchronizeWorkspaceStatus(client, updated());
  resolve(old);
  await pending;
  await flush();
  assert.equal(client.getQueryData<any>(key).status, 'draft');
  assert.equal(client.getQueryData<any>(key).version, 2);
});

test('another tab refreshes its own active queries from an identifier-only signal without a broadcast loop', async (t) => {
  const oldWindow = Object.getOwnPropertyDescriptor(globalThis, 'window');
  const oldChannel = globalThis.BroadcastChannel;
  const browser = new EventTarget();
  Object.defineProperty(globalThis, 'window', { configurable: true, value: browser });
  const messages: unknown[] = [];
  class Channel extends EventTarget {
    static peers = new Set<Channel>();
    name: string;
    constructor(name: string) {
      super();
      this.name = name;
      Channel.peers.add(this);
    }
    postMessage(data: unknown) {
      messages.push(data);
      for (const peer of Channel.peers)
        if (peer !== this && peer.name === this.name) peer.dispatchEvent(new MessageEvent('message', { data }));
    }
    close() {
      Channel.peers.delete(this);
    }
  }
  globalThis.BroadcastChannel = Channel as unknown as typeof BroadcastChannel;
  t.after(() => {
    globalThis.BroadcastChannel = oldChannel;
    if (oldWindow) Object.defineProperty(globalThis, 'window', oldWindow);
    else Reflect.deleteProperty(globalThis, 'window');
  });
  const sender = makeClient(),
    receiver = makeClient();
  const stopSender = listenForWorkspaceStatusChanges(sender);
  const stopReceiver = listenForWorkspaceStatusChanges(receiver);
  const key = ['organizer-resources', 9, 'workspaces'];
  let reads = 0;
  const observer = new QueryObserver(receiver, {
    queryKey: key,
    initialData: [{ id: 18, status: 'ACTIVE' }],
    queryFn: async () => {
      reads++;
      return [{ id: 18, status: 'DRAFT' }];
    }
  });
  const unsubscribe = observer.subscribe(() => {});
  t.after(() => {
    unsubscribe();
    stopSender();
    stopReceiver();
    sender.clear();
    receiver.clear();
  });
  await synchronizeWorkspaceStatus(sender, updated());
  await flush();
  assert.equal(receiver.getQueryData<any>(key)[0].status, 'DRAFT');
  assert.equal(reads, 1);
  assert.equal(messages.length, 1);
  assert.deepEqual(Object.keys(messages[0] as object).sort(), ['source', 'type', 'workspaceId']);
});

test('server-side clients do not open browser channels or share status caches', async (t) => {
  const first = makeClient(),
    second = makeClient();
  t.after(() => {
    first.clear();
    second.clear();
  });
  assert.doesNotThrow(() => listenForWorkspaceStatusChanges(first)());
  second.setQueryData(['workspaces', 'detail', '18'], { id: '18', status: 'active' });
  await synchronizeWorkspaceStatus(first, updated());
  assert.equal(second.getQueryData<any>(['workspaces', 'detail', '18']).status, 'active');
});
