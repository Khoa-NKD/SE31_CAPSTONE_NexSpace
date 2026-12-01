/// <reference types="vite/client" />

interface ImportMetaEnv {
  readonly VITE_API_BASE_URL?: string;
  readonly VITE_BACKEND_API_URL?: string;
  readonly VITE_API_PROXY_TARGET?: string;
  readonly VITE_SPRING_API_PROXY_TARGET?: string;
  readonly VITE_GOOGLE_CLIENT_ID?: string;
  readonly VITE_GOONG_MAPTILES_KEY?: string;
  readonly VITE_GOONG_API_KEY?: string;
  readonly VITE_TURNSTILE_SITE_KEY?: string;
}

interface ImportMeta {
  readonly env: ImportMetaEnv;
}
