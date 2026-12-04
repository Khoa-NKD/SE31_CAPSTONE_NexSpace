import { afterEach, describe, it } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
import * as nodeModule from 'node:module';
import { buildApiUrl, getApiBaseUrl, getWebSocketUrl } from './api-client.ts';
import { useAuthStore } from '../features/auth/store/auth-store.ts';

const srcRoot = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const registerHooksFn = (
  nodeModule as unknown as {
    registerHooks?: (hooks: {
      resolve: (
        specifier: string,
        context: { parentURL?: string },
        nextResolve: (s: string, c: { parentURL?: string }) => unknown
      ) => unknown;
    }) => void;
  }
).registerHooks;

registerHooksFn?.({
  resolve(specifier, context, nextResolve) {
    if (specifier.startsWith('@/')) {
      const targetBase = path.join(srcRoot, specifier.slice(2));
      for (const candidate of [
        `${targetBase}.ts`,
        `${targetBase}.tsx`,
        path.join(targetBase, 'index.ts')
      ]) {
        if (fs.existsSync(candidate)) {
          return nextResolve(pathToFileURL(candidate).href, context);
        }
      }
    }
    if (
      (specifier.startsWith('./') || specifier.startsWith('../')) &&
      context.parentURL?.startsWith('file://')
    ) {
      const parentDir = path.dirname(fileURLToPath(context.parentURL));
      const targetBase = path.resolve(parentDir, specifier);
      if (!fs.existsSync(targetBase)) {
        for (const candidate of [`${targetBase}.ts`, `${targetBase}.tsx`]) {
          if (fs.existsSync(candidate)) {
            return nextResolve(pathToFileURL(candidate).href, context);
          }
        }
      }
    }
    return nextResolve(specifier, context);
  }
});

const { paymentService } = await import('../features/payments/api/service.ts');

const originalFetch = globalThis.fetch;
const originalSetTimeout = globalThis.setTimeout;
const originalWindow = Object.getOwnPropertyDescriptor(globalThis, 'window');
const originalDocument = Object.getOwnPropertyDescriptor(globalThis, 'document');
const originalInternalApiUrl = process.env.INTERNAL_API_URL;
const originalViteApiBaseUrl = process.env.VITE_API_BASE_URL;

afterEach(() => {
  globalThis.fetch = originalFetch;
  globalThis.setTimeout = originalSetTimeout;
  useAuthStore.getState().clearAuth();

  if (originalInternalApiUrl === undefined) delete process.env.INTERNAL_API_URL;
  else process.env.INTERNAL_API_URL = originalInternalApiUrl;

  if (originalViteApiBaseUrl === undefined) delete process.env.VITE_API_BASE_URL;
  else process.env.VITE_API_BASE_URL = originalViteApiBaseUrl;

  if (originalWindow) {
    Object.defineProperty(globalThis, 'window', originalWindow);
  } else {
    delete (globalThis as Record<string, unknown>).window;
  }
  if (originalDocument) {
    Object.defineProperty(globalThis, 'document', originalDocument);
  } else {
    delete (globalThis as Record<string, unknown>).document;
  }
});

describe('API & WebSocket URL resolution for Production, Local Dev, and SSR', () => {
  it('joins endpoints cleanly without double slashes or duplicate /api segments', () => {
    assert.equal(
      buildApiUrl('/customer/bookings/42/receipt/download', 'https://api-v2.nexspace.sbs/api'),
      'https://api-v2.nexspace.sbs/api/customer/bookings/42/receipt/download'
    );
    assert.equal(
      buildApiUrl('/customer/bookings/42/receipt/download', 'https://api-v2.nexspace.sbs/api/'),
      'https://api-v2.nexspace.sbs/api/customer/bookings/42/receipt/download'
    );
    assert.equal(
      buildApiUrl('/api/customer/bookings/42/receipt/download', 'https://api-v2.nexspace.sbs/api'),
      'https://api-v2.nexspace.sbs/api/customer/bookings/42/receipt/download'
    );
    assert.equal(
      buildApiUrl('customer/bookings/42/receipt/download', '/api'),
      '/api/customer/bookings/42/receipt/download'
    );
    assert.equal(
      buildApiUrl('/api/v1/workspaces', 'https://api-v2.nexspace.sbs/api'),
      'https://api-v2.nexspace.sbs/api/v1/workspaces'
    );
    assert.equal(
      buildApiUrl('/health', 'https://api-v2.nexspace.sbs/api/v1/'),
      'https://api-v2.nexspace.sbs/api/v1/health'
    );
    assert.equal(
      buildApiUrl('https://cdn.example.com/file.pdf', 'https://api-v2.nexspace.sbs/api'),
      'https://cdn.example.com/file.pdf'
    );
  });

  it('resolves getApiBaseUrl() across SSR env vars and browser defaults', () => {
    delete (globalThis as Record<string, unknown>).window;
    delete process.env.INTERNAL_API_URL;
    delete process.env.VITE_API_BASE_URL;
    assert.equal(getApiBaseUrl(), 'http://localhost:8080/api');

    process.env.VITE_API_BASE_URL = 'https://api-v2.nexspace.sbs/api/';
    assert.equal(getApiBaseUrl(), 'https://api-v2.nexspace.sbs/api');

    process.env.INTERNAL_API_URL = 'https://internal.nexspace.sbs/api/';
    assert.equal(getApiBaseUrl(), 'https://internal.nexspace.sbs/api');

    Object.defineProperty(globalThis, 'window', {
      value: { location: { protocol: 'https:', host: 'nexspace.sbs' } },
      configurable: true
    });
    assert.equal(getApiBaseUrl(), '/api');
  });

  it('resolves WebSocket URLs from backend origin in Production and falls back to window.location locally', () => {
    assert.equal(
      getWebSocketUrl('/ws-chat', 'https://api-v2.nexspace.sbs/api'),
      'wss://api-v2.nexspace.sbs/ws-chat'
    );
    assert.equal(
      getWebSocketUrl('/ws-chat', 'http://localhost:8080/api'),
      'ws://localhost:8080/ws-chat'
    );

    Object.defineProperty(globalThis, 'window', {
      value: { location: { protocol: 'http:', host: 'localhost:3000' } },
      configurable: true
    });
    assert.equal(getWebSocketUrl('/ws-chat', '/api'), 'ws://localhost:3000/ws-chat');
  });

  it('downloadInvoicePdf requests resolved URL with Bearer token and saves PDF blob', async () => {
    const requested: Array<{ url: string; method?: string; auth?: string }> = [];
    const createdAnchor = {
      href: '',
      download: '',
      clicked: false,
      removed: false,
      click() {
        this.clicked = true;
      },
      remove() {
        this.removed = true;
      }
    };
    let createdBlob: Blob | null = null;
    let revokedUrl = '';
    const scheduledCleanups: Array<() => void> = [];

    useAuthStore.getState().setAuth({
      accessToken: 'jwt-invoice-token',
      user: { id: 12, userName: 'buyer', email: 'buyer@nexspace.sbs', status: 'ACTIVE', role: 'USER' }
    });

    globalThis.setTimeout = ((fn: TimerHandler) => {
      if (typeof fn === 'function') scheduledCleanups.push(fn as () => void);
      return 0 as unknown as ReturnType<typeof setTimeout>;
    }) as unknown as typeof setTimeout;

    Object.defineProperty(globalThis, 'window', {
      value: {
        URL: {
          createObjectURL(blob: Blob) {
            createdBlob = blob;
            return 'blob:invoice-42';
          },
          revokeObjectURL(url: string) {
            revokedUrl = url;
          }
        }
      },
      configurable: true
    });
    Object.defineProperty(globalThis, 'document', {
      value: {
        createElement: () => createdAnchor,
        body: { appendChild: () => {} }
      },
      configurable: true
    });

    globalThis.fetch = async (url, init) => {
      requested.push({
        url: String(url),
        method: init?.method,
        auth: (init?.headers as Record<string, string>)?.Authorization
      });
      return new Response('%PDF-1.4 mock', {
        status: 200,
        headers: { 'content-type': 'application/pdf' }
      });
    };

    await paymentService.downloadInvoicePdf(42);
    scheduledCleanups.forEach((fn) => fn());

    assert.equal(requested.length, 1);
    assert.equal(
      requested[0].url,
      buildApiUrl('/customer/bookings/42/receipt/download', getApiBaseUrl())
    );
    assert.equal(requested[0].method, 'GET');
    assert.equal(requested[0].auth, 'Bearer jwt-invoice-token');
    assert.equal(createdAnchor.download, 'Hoa-don-NexSpace-#42.pdf');
    assert.equal(createdAnchor.clicked, true);
    assert.equal(createdAnchor.removed, true);
    assert.equal(revokedUrl, 'blob:invoice-42');
    assert.ok(createdBlob);
  });
});
