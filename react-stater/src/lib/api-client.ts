import type { ApiResponse } from '@/types/api';

export class ApiError extends Error {
  public status: number;
  public statusText: string;
  public data: unknown;
  public validationErrors?: Record<string, string>;

  constructor(status: number, statusText: string, data: unknown) {
    const errorPayload = data as { message?: string; validationErrors?: Record<string, string>; errors?: Record<string, string> } | null;
    const msg = errorPayload?.message || `HTTP ${status} ${statusText}`;
    super(msg);
    this.name = 'ApiError';
    this.status = status;
    this.statusText = statusText;
    this.data = data;
    this.validationErrors = errorPayload?.validationErrors ?? errorPayload?.errors;
  }
}

export type QueryParamValue = string | number | boolean | undefined | null | Array<string | number | boolean>;

export interface RequestOptions extends Omit<RequestInit, 'body'> {
  baseUrl?: string;
  params?: Record<string, QueryParamValue>;
  signal?: AbortSignal;
  unwrapEnvelope?: boolean; // Default true: unwraps { success, data } envelope
  skipSessionTransitionWait?: boolean;
}

type AuthHeaderProvider = () => string | null | Promise<string | null>;
let authHeaderProvider: AuthHeaderProvider | null = null;

export type UnauthorizedHandler = (status: number, message?: string) => void;
let unauthorizedHandler: UnauthorizedHandler | null = null;
const sessionTransitions = new Map<string, { done: Promise<void>; release: () => void; count: number }>();

/** Queue old-token 401s while a server-confirmed role upgrade installs its replacement session. */
export function beginSessionTransition(authorization: string | null): () => void {
  if (!authorization) return () => {};
  let transition = sessionTransitions.get(authorization);
  if (!transition) {
    let release!: () => void;
    const done = new Promise<void>((resolve) => { release = resolve; });
    transition = { done, release, count: 0 };
    sessionTransitions.set(authorization, transition);
  }
  const activeTransition = transition;
  activeTransition.count++;
  let completed = false;
  return () => {
    if (completed) return;
    completed = true;
    if (--activeTransition.count === 0) {
      sessionTransitions.delete(authorization);
      activeTransition.release();
    }
  };
}

/**
 * Configure dynamic authentication header integration point.
 * Insulates the HTTP client from specific storage mechanisms (cookies, tokens, etc.).
 */
export function setAuthHeaderProvider(provider: AuthHeaderProvider | null): void {
  authHeaderProvider = provider;
}

/**
 * Configure dynamic handler for 401 Unauthorized responses.
 * Triggers session invalidation and re-authentication across tabs and devices.
 */
export function setUnauthorizedHandler(handler: UnauthorizedHandler | null): void {
  unauthorizedHandler = handler;
}

function normalizeApiBaseUrl(rawUrl: string): string {
  const trimmed = rawUrl.trim().replace(/\/+$/, '');
  return trimmed || '/api';
}

/**
 * Resolves the appropriate API base URL with SSR safety for TanStack Start.
 */
export function getApiBaseUrl(): string {
  // Client-side browser execution
  if (typeof window !== 'undefined') {
    return normalizeApiBaseUrl(
      import.meta.env?.VITE_API_BASE_URL || import.meta.env?.VITE_BACKEND_API_URL || '/api'
    );
  }
  // Server-side rendering (SSR) execution inside Node.js / Nitro
  const serverEnv = typeof process !== 'undefined' ? process.env : undefined;
  return normalizeApiBaseUrl(
    serverEnv?.INTERNAL_API_URL ||
      serverEnv?.VITE_API_BASE_URL ||
      serverEnv?.VITE_BACKEND_API_URL ||
      'http://localhost:8080/api'
  );
}

/**
 * Joins an API base URL and endpoint without double slashes or duplicate `/api` segments.
 */
export function buildApiUrl(endpoint: string, baseUrl: string = getApiBaseUrl()): string {
  const trimmedEndpoint = endpoint.trim();
  if (/^https?:\/\//i.test(trimmedEndpoint)) {
    return trimmedEndpoint;
  }

  const normalizedBase = normalizeApiBaseUrl(baseUrl);
  let cleanEndpoint = trimmedEndpoint.startsWith('/') ? trimmedEndpoint : `/${trimmedEndpoint}`;

  if (
    normalizedBase.endsWith('/api/v1') &&
    (cleanEndpoint === '/api/v1' || cleanEndpoint.startsWith('/api/v1/'))
  ) {
    cleanEndpoint = cleanEndpoint.slice('/api/v1'.length) || '/';
  } else if (
    normalizedBase.endsWith('/api') &&
    (cleanEndpoint === '/api' || cleanEndpoint.startsWith('/api/'))
  ) {
    cleanEndpoint = cleanEndpoint.slice('/api'.length) || '/';
  }

  if (cleanEndpoint === '/' && normalizedBase !== '/') {
    return normalizedBase;
  }
  return `${normalizedBase}${cleanEndpoint}`;
}

/**
 * Resolves a WebSocket endpoint URL from the configured Backend API base URL,
 * falling back to `window.location` only when the API base URL is relative (local proxy).
 */
export function getWebSocketUrl(
  path: string = '/ws-chat',
  baseUrl: string = getApiBaseUrl()
): string {
  const cleanPath = path.startsWith('/') ? path : `/${path}`;
  const normalizedBase = normalizeApiBaseUrl(baseUrl);

  if (/^https?:\/\//i.test(normalizedBase)) {
    const parsed = new URL(normalizedBase);
    const wsProto = parsed.protocol === 'https:' ? 'wss:' : 'ws:';
    return `${wsProto}//${parsed.host}${cleanPath}`;
  }

  if (typeof window !== 'undefined' && window.location) {
    const wsProto = window.location.protocol === 'https:' ? 'wss:' : 'ws:';
    return `${wsProto}//${window.location.host}${cleanPath}`;
  }

  return `ws://localhost:8080${cleanPath}`;
}

/**
 * Serializes query parameters into a URL-encoded string.
 */
export function buildQueryString(params?: Record<string, QueryParamValue>): string {
  if (!params) return '';

  const searchParams = new URLSearchParams();
  for (const [key, value] of Object.entries(params)) {
    if (value === undefined || value === null) continue;

    if (Array.isArray(value)) {
      value.forEach((v) => searchParams.append(key, String(v)));
    } else {
      searchParams.append(key, String(value));
    }
  }

  const query = searchParams.toString();
  return query ? `?${query}` : '';
}

/**
 * Core HTTP Request Execution.
 */
export async function request<T>(
  endpoint: string,
  method: 'GET' | 'POST' | 'PUT' | 'PATCH' | 'DELETE',
  body?: unknown,
  options: RequestOptions = {}
): Promise<T> {
  const { params, headers: customHeaders, unwrapEnvelope = true, skipSessionTransitionWait = false,
    signal, baseUrl = getApiBaseUrl(), ...restOptions } = options;

  const queryString = buildQueryString(params);
  const fullUrl = `${buildApiUrl(endpoint, baseUrl)}${queryString}`;

  const headers: Record<string, string> = {
    Accept: 'application/json',
    ...(customHeaders as Record<string, string>)
  };

  // Add JSON Content-Type when sending a body
  if (body !== undefined && !(body instanceof FormData)) {
    headers['Content-Type'] = 'application/json';
  }

  // Inject authentication header if a provider is configured
  if (authHeaderProvider && !headers['Authorization']) {
    try {
      const authHeader = await authHeaderProvider();
      if (authHeader) {
        headers['Authorization'] = authHeader;
      }
    } catch {
      // Ignore auth provider errors during public requests
    }
  }

  const fetchOptions: RequestInit = {
    method,
    headers,
    signal,
    ...restOptions
  };

  if (body !== undefined) {
    fetchOptions.body = body instanceof FormData ? body : JSON.stringify(body);
  }

  const response = await fetch(fullUrl, fetchOptions);

  // Handle 204 No Content
  if (response.status === 204) {
    return null as unknown as T;
  }

  const contentType = response.headers.get('content-type') || '';
  const isJson = contentType.includes('application/json');

  let responseData: unknown = null;
  if (isJson) {
    try {
      responseData = await response.json();
    } catch {
      responseData = null;
    }
  } else {
    responseData = await response.text();
  }

  if (!response.ok) {
    if (response.status === 401 && unauthorizedHandler) {
      const errorPayload = responseData as { message?: string } | null;
      if (!skipSessionTransitionWait) await sessionTransitions.get(headers['Authorization'])?.done;
      // A response sent with the old role's JWT must not revoke a newer, valid session.
      let currentAuthorization: string | null = headers['Authorization'] ?? null;
      try {
        if (authHeaderProvider) currentAuthorization = await authHeaderProvider();
      } catch {
        // Preserve normal unauthorized handling if the session provider itself is unavailable.
      }
      if ((headers['Authorization'] ?? null) === currentAuthorization)
        unauthorizedHandler(response.status, errorPayload?.message);
    }
    throw new ApiError(response.status, response.statusText, responseData);
  }

  // Envelope Unwrapping:
  // If the payload matches { success: true, data: T }, return data.
  // Otherwise, return responseData directly (e.g. PageResponse or raw array/DTO).
  if (unwrapEnvelope && responseData && typeof responseData === 'object' && 'data' in responseData) {
    const envelope = responseData as ApiResponse<T>;
    return envelope.data;
  }

  return responseData as T;
}

/**
 * Convenient typed API client object.
 */
export const apiClient = {
  get: <T>(endpoint: string, options?: RequestOptions): Promise<T> =>
    request<T>(endpoint, 'GET', undefined, options),

  post: <T>(endpoint: string, body?: unknown, options?: RequestOptions): Promise<T> =>
    request<T>(endpoint, 'POST', body, options),

  put: <T>(endpoint: string, body?: unknown, options?: RequestOptions): Promise<T> =>
    request<T>(endpoint, 'PUT', body, options),

  patch: <T>(endpoint: string, body?: unknown, options?: RequestOptions): Promise<T> =>
    request<T>(endpoint, 'PATCH', body, options),

  delete: <T>(endpoint: string, options?: RequestOptions): Promise<T> =>
    request<T>(endpoint, 'DELETE', undefined, options)
};

export default apiClient;
