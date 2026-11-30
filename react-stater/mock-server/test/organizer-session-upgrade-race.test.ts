import { strict as assert } from 'node:assert';
import { test } from 'node:test';
import { request, setAuthHeaderProvider, setUnauthorizedHandler, beginSessionTransition } from '../../src/lib/api-client.ts';

test('a delayed 401 for the old JWT cannot clear the newly upgraded session', async () => {
  const originalFetch = globalThis.fetch;
  let token = 'Bearer old-user-test-token';
  let revoked = 0;
  let resolveFetch!: (response: Response) => void;
  let started!: () => void;
  const startedPromise = new Promise<void>((resolve) => { started = resolve; });
  setAuthHeaderProvider(() => token);
  setUnauthorizedHandler(() => { revoked++; });
  globalThis.fetch = async () => { started(); return new Promise<Response>((resolve) => { resolveFetch = resolve; }); };
  try {
    const pending = request('/old-request', 'GET', undefined, { baseUrl: 'https://example.test/api' });
    await startedPromise;
    token = 'Bearer new-organizer-test-token';
    resolveFetch(new Response(JSON.stringify({ message: 'Old role token' }), { status: 401, headers: { 'content-type': 'application/json' } }));
    await assert.rejects(pending);
    assert.equal(revoked, 0);
    globalThis.fetch = async () => new Response('{}', { status: 401, headers: { 'content-type': 'application/json' } });
    await assert.rejects(request('/current-request', 'GET', undefined, { baseUrl: 'https://example.test/api' }));
    assert.equal(revoked, 1);
    setAuthHeaderProvider(() => null);
    await assert.rejects(request('/no-session', 'GET', undefined, { baseUrl: 'https://example.test/api' }));
    assert.equal(revoked, 2);
  } finally {
    globalThis.fetch = originalFetch;
    setAuthHeaderProvider(null);
    setUnauthorizedHandler(null);
  }
});

test('old-token failures wait while the successful signing response installs its replacement JWT', async () => {
  const originalFetch = globalThis.fetch;
  let authorization = 'Bearer old-token-before-response';
  let revoked = 0;
  setAuthHeaderProvider(() => authorization);
  setUnauthorizedHandler(() => { revoked++; });
  globalThis.fetch = async () => new Response('{}', { status: 401, headers: { 'content-type': 'application/json' } });
  const finish = beginSessionTransition(authorization);
  try {
    const pending = request('/background-query', 'GET', undefined, { baseUrl: 'https://example.test/api' });
    const rejected = assert.rejects(pending);
    await new Promise<void>((resolve) => setImmediate(resolve));
    assert.equal(revoked, 0);
    authorization = 'Bearer replacement-organizer-token';
    finish();
    await rejected;
    assert.equal(revoked, 0);
  } finally {
    finish(); globalThis.fetch = originalFetch;
    setAuthHeaderProvider(null); setUnauthorizedHandler(null);
  }
});

test('a rejected signing request is never trapped waiting for its own session transition', async () => {
  const originalFetch = globalThis.fetch;
  let revoked = 0;
  setAuthHeaderProvider(() => 'Bearer rejected-signing-token');
  setUnauthorizedHandler(() => { revoked++; });
  globalThis.fetch = async () => new Response('{}', { status: 401, headers: { 'content-type': 'application/json' } });
  const finish = beginSessionTransition('Bearer rejected-signing-token');
  try {
    await assert.rejects(request('/organizer/contract/sign', 'POST', {}, {
      baseUrl: 'https://example.test/api', skipSessionTransitionWait: true
    }));
    assert.equal(revoked, 1);
  } finally {
    finish(); globalThis.fetch = originalFetch;
    setAuthHeaderProvider(null); setUnauthorizedHandler(null);
  }
});
