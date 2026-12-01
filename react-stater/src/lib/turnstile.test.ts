import { afterEach, describe, it } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { pathToFileURL, fileURLToPath } from 'node:url';
import * as nodeModule from 'node:module';
import {
  TURNSTILE_ACTIONS,
  TURNSTILE_SCRIPT_SRC,
  extractTurnstileErrorCode,
  loadTurnstileScript,
  resetTurnstileScriptLoader
} from './turnstile.ts';
import { ApiError } from './api-client.ts';
import { authService } from '../features/auth/api/auth-service.ts';
import {
  submitApplication,
  submitApplicationDraft
} from '../features/organizer-application/api/application.ts';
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
      for (const candidate of [`${targetBase}.ts`, `${targetBase}.tsx`, path.join(targetBase, 'index.ts')]) {
        if (fs.existsSync(candidate)) {
          return nextResolve(pathToFileURL(candidate).href, context);
        }
      }
    }
    if ((specifier.startsWith('./') || specifier.startsWith('../')) && context.parentURL?.startsWith('file://')) {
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

const { workspaceService } = await import('../features/workspaces/api/service.ts');
const { resourceAvailabilityService } = await import('../features/resource-availability/api/service.ts');

const originalFetch = globalThis.fetch;
const originalWindow = Object.getOwnPropertyDescriptor(globalThis, 'window');
const originalDocument = Object.getOwnPropertyDescriptor(globalThis, 'document');

afterEach(() => {
  globalThis.fetch = originalFetch;
  resetTurnstileScriptLoader();
  useAuthStore.getState().clearAuth();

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

describe('Cloudflare Turnstile helpers and API wire contracts', () => {
  it('defines exact Backend-matched Turnstile action names for all 6 functions', () => {
    assert.deepEqual(TURNSTILE_ACTIONS, {
      REGISTER: 'register',
      LOGIN: 'login',
      FORGOT_PASSWORD: 'forgot_password',
      RESEND_OTP: 'resend_otp',
      ORGANIZER_REGISTRATION: 'organizer_registration',
      CREATE_BOOKING: 'create_booking'
    });
  });

  it('extracts backend CAPTCHA error codes from ApiError payloads', () => {
    for (const code of [
      'CAPTCHA_REQUIRED',
      'CAPTCHA_INVALID',
      'CAPTCHA_EXPIRED',
      'CAPTCHA_DUPLICATE',
      'CAPTCHA_ACTION_MISMATCH',
      'CAPTCHA_HOSTNAME_MISMATCH',
      'CAPTCHA_SERVICE_UNAVAILABLE'
    ]) {
      const apiErr = new ApiError(400, 'Bad Request', {
        success: false,
        message: 'Captcha failed',
        errors: { captcha: code }
      });
      assert.equal(extractTurnstileErrorCode(apiErr), code);
    }

    const nonCaptchaErr = new ApiError(400, 'Bad Request', {
      success: false,
      message: 'Validation failed',
      errors: { email: 'Invalid email' }
    });
    assert.equal(extractTurnstileErrorCode(nonCaptchaErr), null);
    assert.equal(extractTurnstileErrorCode(new Error('network')), null);
  });

  it('fails cleanly when loadTurnstileScript runs outside a browser (SSR)', async () => {
    delete (globalThis as Record<string, unknown>).window;
    delete (globalThis as Record<string, unknown>).document;
    await assert.rejects(loadTurnstileScript(50), /browser environment/);
  });

  it('deduplicates concurrent script loads and recovers after script error for retry', async () => {
    interface MockScriptElement {
      src: string;
      async: boolean;
      defer: boolean;
      parentNode: { removeChild: (node: MockScriptElement) => void } | null;
      listeners: Record<string, Array<() => void>>;
      addEventListener: (ev: string, fn: () => void) => void;
      removeEventListener: (ev: string, fn: () => void) => void;
    }

    const appendedScripts: MockScriptElement[] = [];

    const mockHead = {
      appendChild(node: MockScriptElement) {
        node.parentNode = mockHead;
        appendedScripts.push(node);
      },
      removeChild(node: MockScriptElement) {
        node.parentNode = null;
      }
    };

    const mockWindow: Record<string, unknown> = {
      setTimeout: globalThis.setTimeout.bind(globalThis),
      clearTimeout: globalThis.clearTimeout.bind(globalThis)
    };
    const mockDocument = {
      head: mockHead,
      querySelector: () => null,
      createElement: () => {
        const el = {
          src: '',
          async: false,
          defer: false,
          parentNode: null as typeof mockHead | null,
          listeners: {} as Record<string, Array<() => void>>,
          addEventListener(ev: string, fn: () => void) {
            el.listeners[ev] = el.listeners[ev] || [];
            el.listeners[ev].push(fn);
          },
          removeEventListener(ev: string, fn: () => void) {
            el.listeners[ev] = (el.listeners[ev] || []).filter((item) => item !== fn);
          }
        };
        return el;
      }
    };

    Object.defineProperty(globalThis, 'window', { value: mockWindow, configurable: true });
    Object.defineProperty(globalThis, 'document', { value: mockDocument, configurable: true });

    // Concurrent calls reuse a single <script> tag
    const first = loadTurnstileScript(500);
    const second = loadTurnstileScript(500);
    assert.equal(appendedScripts.length, 1);
    assert.equal(appendedScripts[0].src, TURNSTILE_SCRIPT_SRC);
    assert.equal(appendedScripts[0].async, true);
    assert.equal(appendedScripts[0].defer, true);

    // Trigger script load failure and verify cache clears for retry
    appendedScripts[0].listeners.error?.forEach((fn) => fn());
    await assert.rejects(first, /Failed to load/);
    await assert.rejects(second, /Failed to load/);

    const retry = loadTurnstileScript(500);
    assert.equal(appendedScripts.length, 2);
    mockWindow.turnstile = {
      render: () => 'widget-1',
      reset: () => {},
      remove: () => {},
      getResponse: () => 'tok'
    };
    appendedScripts[1].listeners.load?.forEach((fn) => fn());
    const api = await retry;
    assert.equal(api.render({} as HTMLElement, { sitekey: 'test' }), 'widget-1');
  });

  it('includes turnstileToken in all 6 protected Frontend service requests and omits it for Google OAuth', async () => {
    const capturedRequests: Array<{ url: string; body: unknown }> = [];
    Object.defineProperty(globalThis, 'window', {
      value: { location: { href: 'http://localhost:3000/' } },
      configurable: true
    });
    useAuthStore.getState().setAuth({
      accessToken: 'jwt-user-token',
      user: { id: 7, userName: 'tester', email: 'tester@nexspace.vn', status: 'ACTIVE', role: 'USER' }
    });

    globalThis.fetch = async (url, init) => {
      let parsedBody: unknown = null;
      if (typeof init?.body === 'string') {
        parsedBody = JSON.parse(init.body);
      } else if (init?.body instanceof FormData) {
        parsedBody = init.body;
      }
      capturedRequests.push({ url: String(url), body: parsedBody });
      return Response.json({ success: true, data: {} });
    };

    await authService.login({ username: 'tester', password: 'pw', turnstileToken: 'tok-login' });
    await authService.register({
      userName: 'tester2',
      email: 'tester2@nexspace.vn',
      password: 'Password123',
      firstName: 'Test',
      lastName: 'User',
      turnstileToken: 'tok-reg'
    });
    await authService.initiateForgotPassword('tester@nexspace.vn', 'tok-forgot');
    await authService.resendVerification('tester@nexspace.vn', 'tok-resend');
    await authService.loginWithGoogle('google-id-token');
    await submitApplicationDraft('tok-org-draft');
    await submitApplication(
      {
        legalName: 'Co',
        businessType: 'LIMITED_LIABILITY',
        taxId: '0123456789',
        representativeName: 'Rep',
        address: 'Addr',
        contactPhone: '0901234567',
        contactEmail: 'co@example.com',
        registrationReason: 'Reason'
      },
      new File(['%PDF'], 'license.pdf', { type: 'application/pdf' }),
      'tok-org-multipart'
    );
    delete (globalThis as Record<string, unknown>).window;
    await workspaceService.createBooking({
      workspaceId: 1,
      resourceId: 2,
      startTime: '2026-12-05T09:00:00',
      endTime: '2026-12-05T11:00:00',
      turnstileToken: 'tok-booking'
    });
    await resourceAvailabilityService.holdResource({
      resourceId: 2,
      startTime: '2026-12-05T09:00:00',
      endTime: '2026-12-05T11:00:00',
      turnstileToken: 'tok-hold'
    });

    assert.equal(capturedRequests.length, 9);
    assert.deepEqual((capturedRequests[0].body as Record<string, unknown>).turnstileToken, 'tok-login');
    assert.deepEqual((capturedRequests[1].body as Record<string, unknown>).turnstileToken, 'tok-reg');
    assert.deepEqual((capturedRequests[2].body as Record<string, unknown>).turnstileToken, 'tok-forgot');
    assert.deepEqual((capturedRequests[3].body as Record<string, unknown>).turnstileToken, 'tok-resend');
    assert.equal('turnstileToken' in (capturedRequests[4].body as Record<string, unknown>), false);
    assert.deepEqual((capturedRequests[5].body as Record<string, unknown>).turnstileToken, 'tok-org-draft');

    const formData = capturedRequests[6].body as FormData;
    assert.equal(formData.get('turnstileToken'), 'tok-org-multipart');

    assert.deepEqual((capturedRequests[7].body as Record<string, unknown>).turnstileToken, 'tok-booking');
    assert.deepEqual((capturedRequests[8].body as Record<string, unknown>).turnstileToken, 'tok-hold');
  });
});
