export const TURNSTILE_ACTIONS = {
  REGISTER: 'register',
  LOGIN: 'login',
  FORGOT_PASSWORD: 'forgot_password',
  RESEND_OTP: 'resend_otp',
  ORGANIZER_REGISTRATION: 'organizer_registration',
  CREATE_BOOKING: 'create_booking'
} as const;

export type TurnstileAction = (typeof TURNSTILE_ACTIONS)[keyof typeof TURNSTILE_ACTIONS];

export type TurnstileStatus = 'idle' | 'loading' | 'verified' | 'expired' | 'error' | 'timeout';

export interface TurnstileRenderOptions {
  sitekey: string;
  action?: TurnstileAction;
  theme?: 'light' | 'dark' | 'auto';
  language?: string;
  size?: 'normal' | 'compact' | 'flexible';
  appearance?: 'always' | 'execute' | 'interaction-only';
  retry?: 'auto' | 'never';
  'refresh-expired'?: 'auto' | 'manual' | 'never';
  callback?: (token: string) => void;
  'error-callback'?: (errorCode?: string) => void;
  'expired-callback'?: () => void;
  'timeout-callback'?: () => void;
}

export interface TurnstileApi {
  render: (container: HTMLElement | string, options: TurnstileRenderOptions) => string;
  reset: (widgetId?: string) => void;
  remove: (widgetId?: string) => void;
  getResponse: (widgetId?: string) => string | undefined;
}

declare global {
  interface Window {
    turnstile?: TurnstileApi;
  }
}

export const TURNSTILE_SCRIPT_SRC =
  'https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit';

let scriptLoadPromise: Promise<TurnstileApi> | null = null;

/**
 * Resets the singleton loader cache (useful for script retry and isolated unit tests).
 */
export function resetTurnstileScriptLoader(): void {
  scriptLoadPromise = null;
}

/**
 * Resolves the Cloudflare Turnstile public site key from environment variables.
 */
export function getTurnstileSiteKey(): string {
  const envValue = (import.meta as unknown as { env?: Record<string, string | undefined> }).env
    ?.VITE_TURNSTILE_SITE_KEY;
  return typeof envValue === 'string' ? envValue.trim() : '';
}

/**
 * Loads the Cloudflare Turnstile explicit-render script once across the browser session.
 */
export function loadTurnstileScript(timeoutMs = 15000): Promise<TurnstileApi> {
  if (typeof window === 'undefined' || typeof document === 'undefined') {
    return Promise.reject(new Error('Cloudflare Turnstile can only load in a browser environment.'));
  }

  if (window.turnstile && typeof window.turnstile.render === 'function') {
    return Promise.resolve(window.turnstile);
  }

  if (scriptLoadPromise) {
    return scriptLoadPromise;
  }

  scriptLoadPromise = new Promise<TurnstileApi>((resolve, reject) => {
    let settled = false;
    const finishReject = (reason: Error) => {
      if (settled) return;
      settled = true;
      scriptLoadPromise = null;
      reject(reason);
    };
    const finishResolve = (api: TurnstileApi) => {
      if (settled) return;
      settled = true;
      resolve(api);
    };

    const timer = window.setTimeout(() => {
      finishReject(new Error('Timed out while loading Cloudflare Turnstile script.'));
    }, timeoutMs);

    const existing = document.querySelector<HTMLScriptElement>(
      `script[src="${TURNSTILE_SCRIPT_SRC}"]`
    );
    const script = existing ?? document.createElement('script');

    const handleLoad = () => {
      window.clearTimeout(timer);
      if (window.turnstile && typeof window.turnstile.render === 'function') {
        finishResolve(window.turnstile);
      } else {
        finishReject(new Error('Cloudflare Turnstile API is unavailable after script load.'));
      }
    };

    const handleError = () => {
      window.clearTimeout(timer);
      script.removeEventListener('load', handleLoad);
      script.removeEventListener('error', handleError);
      if (!existing && script.parentNode) {
        script.parentNode.removeChild(script);
      }
      finishReject(new Error('Failed to load Cloudflare Turnstile script.'));
    };

    script.addEventListener('load', handleLoad, { once: true });
    script.addEventListener('error', handleError, { once: true });

    if (!existing) {
      script.src = TURNSTILE_SCRIPT_SRC;
      script.async = true;
      script.defer = true;
      document.head.appendChild(script);
    } else if (window.turnstile && typeof window.turnstile.render === 'function') {
      window.clearTimeout(timer);
      finishResolve(window.turnstile);
    }
  });

  return scriptLoadPromise;
}

/**
 * Extracts backend CAPTCHA error code (`CAPTCHA_*`) from an API error payload if present.
 */
export function extractTurnstileErrorCode(error: unknown): string | null {
  if (!error || typeof error !== 'object') {
    return null;
  }
  const errObj = error as {
    validationErrors?: Record<string, string>;
    data?: { errors?: Record<string, string> } | null;
  };
  const code = errObj.validationErrors?.captcha ?? errObj.data?.errors?.captcha;
  return typeof code === 'string' && code.startsWith('CAPTCHA_') ? code : null;
}
