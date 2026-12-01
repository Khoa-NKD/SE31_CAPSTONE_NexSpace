# Tài liệu tích hợp Cloudflare Turnstile CAPTCHA — NexSpace

Tài liệu kỹ thuật và hướng dẫn vận hành cho việc tích hợp **Cloudflare Turnstile CAPTCHA** trên cả Frontend (`react-stater`) và Backend (`spring-starter`) của hệ thống **NexSpace**.

---

## 1. Tổng quan & Cấu hình Cloudflare Widget

Mục tiêu tích hợp là ngăn chặn bot tự động, spam đăng ký/đặt chỗ, brute-force, credential stuffing và lạm dụng giữ chỗ tài nguyên trên 6 luồng nghiệp vụ trọng yếu mà không làm gián đoạn trải nghiệm người dùng hợp lệ.

| Thuộc tính | Giá trị cấu hình |
| --- | --- |
| **CAPTCHA Provider** | Cloudflare Turnstile |
| **Widget Name** | `NexSpace Authentication` |
| **Widget Mode** | `Managed` (tự động xác minh hoặc hiển thị challenge khi cần) |
| **Pre-clearance** | `No` |
| **Số lượng Widget** | Dùng chung **1 Widget duy nhất** cho toàn bộ 6 chức năng, phân biệt qua `action` |
| **Siteverify Endpoint** | `POST https://challenges.cloudflare.com/turnstile/v0/siteverify` |
| **Thời hạn Token tối đa** | `300` giây (`app.turnstile.max-token-age-seconds=300`), chỉ dùng **1 lần duy nhất** |

---

## 2. Biến môi trường Frontend & Backend

> [!CAUTION]
> **Nguyên tắc bảo mật Secret Key**: Tuyệt đối không hardcode `VITE_TURNSTILE_SITE_KEY` hoặc `TURNSTILE_SECRET_KEY` trong mã nguồn, không ghi Secret Key thật vào file `.example` hay bất kỳ file nào được Git theo dõi, không gửi Secret Key từ Frontend và không log token/secret thô.

### 2.1. Frontend (`react-stater`)

| Biến môi trường | Vị trí khai báo | Ý nghĩa |
| --- | --- | --- |
| `VITE_TURNSTILE_SITE_KEY` | `.env` (local, bị gitignore) / Biến môi trường Vercel / `.env.example` (chỉ chứa test key) | Public Site Key truyền vào `window.turnstile.render(...)` |

Kiểu TypeScript của `ImportMetaEnv` được khai báo tại `src/vite-env.d.ts`. Giá trị mẫu trong `.env.example` dùng Cloudflare test site key (`1x00000000000000000000AA`).

### 2.2. Backend (`spring-starter`)

Cấu hình trong `src/main/resources/application.properties` và map vào `TurnstileProperties` (`@ConfigurationProperties(prefix = "app.turnstile")`):

| Property | Biến môi trường | Mặc định | Ý nghĩa |
| --- | --- | --- | --- |
| `app.turnstile.enabled` | `TURNSTILE_ENABLED` | `true` | Bật/tắt xác minh Turnstile (profile `prod`/`production` bắt buộc `true`) |
| `app.turnstile.secret-key` | `TURNSTILE_SECRET_KEY` | *(rỗng)* | Server-side Secret Key gọi Siteverify |
| `app.turnstile.allowed-hostnames` | `TURNSTILE_ALLOWED_HOSTNAMES` | *(rỗng)* | Danh sách hostname hợp lệ, phân tách bằng dấu phẩy |
| `app.turnstile.verify-url` | `TURNSTILE_VERIFY_URL` | `https://challenges.cloudflare.com/turnstile/v0/siteverify` | URL API xác minh của Cloudflare |
| `app.turnstile.connect-timeout-ms` | — | `3000` | HTTP connect timeout |
| `app.turnstile.read-timeout-ms` | — | `5000` | HTTP request timeout |
| `app.turnstile.max-retries` | — | `1` | Số lần retry khi lỗi mạng/timeout với cùng `idempotency_key` |
| `app.turnstile.max-token-length` | — | `2048` | Giới hạn độ dài token từ client |
| `app.turnstile.max-token-age-seconds` | — | `300` | Tuổi tối đa của `challenge_ts` |
| `app.turnstile.replay-ttl-seconds` | — | `360` | Thời gian lưu hash chống tái sử dụng token trong bộ nhớ |
| `app.turnstile.trust-proxy-headers` | `TURNSTILE_TRUST_PROXY_HEADERS` | `false` | Chỉ tin cậy proxy IP header khi chạy sau reverse proxy đáng tin cậy |

File mẫu `src/main/resources/application-local.properties.example` chỉ chứa Cloudflare test secret key (`1x0000000000000000000000000000000AA`). Cấu hình local thật đặt tại `application-local.properties` (nằm trong `.gitignore`).

---

## 3. Kiến trúc Frontend Reusable Component & UX

### 3.1. Script Loader & Helpers (`src/lib/turnstile.ts`)

- `TURNSTILE_ACTIONS`: Hằng số ánh xạ 1-1 với Backend (`register`, `login`, `forgot_password`, `resend_otp`, `organizer_registration`, `create_booking`).
- `loadTurnstileScript(timeoutMs)`: Singleton loader bất đồng bộ chèn `<script src="https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit" async defer>`. SSR-safe (chặn ngoài môi trường trình duyệt), tự xóa cache promise khi lỗi/timeout để cho phép retry.
- `getTurnstileSiteKey()`: Đọc `import.meta.env.VITE_TURNSTILE_SITE_KEY`.
- `extractTurnstileErrorCode(error)`: Trích xuất mã `CAPTCHA_*` từ `ApiError.validationErrors.captcha` hoặc `ApiError.data.errors.captcha`.

### 3.2. Component tái sử dụng (`src/components/security/turnstile-widget.tsx`)

`TurnstileWidget` (dùng `forwardRef` expose `{ reset }`) dùng chung cho cả 6 chức năng:

- Hỗ trợ **Managed Mode**, cấu hình `action`, `onTokenChange`, `onErrorCode`, `disabled`, `showHint`.
- Tự động đồng bộ **Light/Dark theme** qua `useTheme()` (`resolvedTheme`) và **i18n VI/EN** qua `useLanguage()` (`src/features/landing/context/language-context.tsx` với nhóm key `turnstile.*`).
- Đầy đủ callbacks: `callback` (nhận token), `error-callback`, `expired-callback`, `timeout-callback` cùng timeout guard khi tải script.
- Hiển thị trạng thái `loading`, `verified`, `expired`, `error`, `unconfigured` (nếu thiếu Site Key), nút **Thử lại / Retry** thân thiện với screen reader (`role="status"`, `aria-live="polite"`, `aria-busy`) và bố cục `w-full max-w-full overflow-hidden` tránh tràn ngang trên mobile.
- Dọn dẹp widget bằng `window.turnstile.remove(widgetId)` khi unmount.
- **Không lưu token** vào `localStorage`, `sessionStorage` hay `cookies` (chỉ giữ trong React state/ref tạm thời của phiên submit).
- **Reset sau mỗi request**: Mọi form đều gọi `turnstileRef.current?.reset()` và xóa token sau khi submit xong (cả thành công lẫn thất bại).

### 3.3. Cách xử lý đặc biệt cho Luồng 5 (Organizer Registration) & Luồng 6 (Create Booking)

- **Organizer Registration (`application-form.tsx`)**: `TurnstileWidget` chỉ render tại bước cuối cùng ngay trước nút gửi hồ sơ (`submitApplicationDraft` / `submitApplication`), không xuất hiện ở bước tạo/lưu bản nháp hay upload tài liệu. Khi CAPTCHA lỗi hoặc hết hạn (kể cả HTTP `403 CAPTCHA_ACTION_MISMATCH` / `CAPTCHA_HOSTNAME_MISMATCH`), toàn bộ dữ liệu doanh nghiệp và tài liệu đã tải lên vẫn được giữ nguyên (tránh kích hoạt nhầm `accessError`).
- **Create Booking (Deferred Hold)**: Tại màn hình chọn workspace/chỗ ngồi/ngày giờ/xem giá (`seats-page.tsx`, `seat-reservation-widget.tsx`), người dùng chưa phải giải CAPTCHA và chưa gọi `POST /api/bookings`. Thay vào đó, thông số đặt chỗ (`workspaceId`, `resourceId`, `startTime`, `endTime`, `priceType`, `partySize`) được chuyển sang trang `/workspaces/review`. Tại bước xác nhận cuối cùng (`PriceBreakdownCard`), `<TurnstileWidget action="create_booking" />` đặt ngay trên nút xác nhận cuối cùng, giữ nguyên Workspace/Seat/Thời gian/Voucher/Add-on nếu xác minh thất bại.

---

## 4. Kiến trúc Backend Centralized Verification

Package tập trung: `base.api.shared.security.turnstile`

| Thành phần | Vai trò |
| --- | --- |
| `TurnstileAction` | Enum 6 action bắt buộc (`register`, `login`, `forgot_password`, `resend_otp`, `organizer_registration`, `create_booking`) |
| `TurnstileErrorCode` | 7 mã lỗi chuẩn hóa `CAPTCHA_*` kèm `HttpStatus` |
| `TurnstileVerificationException` | Runtime exception mang `TurnstileErrorCode` và message tiếng Việt thân thiện |
| `TurnstileProperties` | Bind `app.turnstile.*`, parse `allowedHostnames`, che giấu `secretKey` trong `toString()` |
| `TurnstileConfigurationValidator` | `@PostConstruct` fail-fast khi profile `prod`/`production` tắt Turnstile, thiếu secret, dùng dummy test secret key hoặc thiếu `allowedHostnames` |
| `TurnstileVerificationResponse` | DTO ánh xạ phản hồi Siteverify JSON (`success`, `challenge_ts`, `hostname`, `action`, `error-codes`) |
| `TurnstileTokenRequestDto` | Record nhận `{ turnstileToken }` cho các endpoint chỉ cần token (vd. `POST /api/organizer/applications/submit`) |
| `ITurnstileVerificationService` | Interface xác minh nhận `(token, expectedAction, HttpServletRequest / clientIp)` |
| `TurnstileVerificationServiceImpl` | Triển khai xác minh dùng `java.net.http.HttpClient` |

### Chuỗi kiểm tra bảo mật trong `TurnstileVerificationServiceImpl`

1. Kiểm tra cấu hình hợp lệ (`enabled`, `secretKey`, `allowedHostnames`). Khi chạy ở `prod`/`production` mà `enabled=false`, luôn **fail-closed**.
2. Kiểm tra `token` khác `null`/rỗng (`CAPTCHA_REQUIRED` - 400) và độ dài `<= 2048` (`CAPTCHA_INVALID` - 400).
3. **Anti-replay nguyên tử**: Tính SHA-256 hex digest của token và đánh dấu in-flight trong `ConcurrentHashMap<String, ReplayState>` trước khi gọi Cloudflare để ngăn nhiều request song song dùng chung 1 token (`CAPTCHA_DUPLICATE` - 409). Nếu Cloudflare trả lỗi tạm thời `503` (mạng/timeout), nhả in-flight lock; nếu token đã xác minh thành công hoặc bị Cloudflare từ chối vĩnh viễn, giữ trạng thái chặn tái sử dụng cho đến hết `replayTtlSeconds` (`360s`).
4. Gọi `POST https://challenges.cloudflare.com/turnstile/v0/siteverify` với `secret`, `response`, `idempotency_key` (UUID giữ nguyên khi retry), `remoteip` (`request.getRemoteAddr()` mặc định; chỉ đọc proxy header khi `trustProxyHeaders=true`). Retry `maxRetries` lần nếu gặp timeout/`IOException`/HTTP 5xx.
5. Kiểm tra phản hồi Cloudflare:
   - `success == true` (nếu `timeout-or-duplicate` -> `CAPTCHA_EXPIRED`, ngược lại -> `CAPTCHA_INVALID`).
   - Kiểm tra `hostname` nằm trong `allowedHostnames` (`CAPTCHA_HOSTNAME_MISMATCH` - 403).
   - Kiểm tra `action` khớp chính xác với `expectedAction` do Controller/Server chỉ định (`CAPTCHA_ACTION_MISMATCH` - 403) — không tin tưởng `action` từ client.
   - Kiểm tra `challenge_ts` còn trong hạn `maxTokenAgeSeconds` (`300s`) (`CAPTCHA_EXPIRED` - 400).
6. Đăng ký handler trong `GlobalExceptionHandler` trả về cấu trúc `ApiResponse` chuẩn với `errors: { "captcha": "CAPTCHA_*" }`.

### Chống lộ thông tin tài khoản ở Forgot Password (`AuthServiceImpl` & `AuthController`)

- `AuthServiceImpl.initiateForgotPassword` trả về im lặng nếu email không tồn tại, tài khoản bị xóa hoặc là tài khoản Google không dùng mật khẩu nội bộ, đồng thời `AuthController.initiateForgotPassword` luôn trả thông điệp chung (`"Nếu email tồn tại trong hệ thống, hướng dẫn đặt lại mật khẩu đã được gửi."`) sau khi Turnstile xác minh thành công.

---

## 5. Bảng ánh xạ 6 chức năng – Endpoint – Turnstile Action – Điểm loại trừ

| STT | Chức năng | Endpoint Backend | Turnstile Action (Server ép buộc) | Vị trí Frontend |
| --- | --- | --- | --- | --- |
| 1 | Register Account | `POST /api/auth/register` | `register` | `SignUpForm` (`sign-up-form.tsx`) |
| 2 | Login (Customer / Organizer / Admin) | `POST /api/auth/login` | `login` | `SignInForm` (`sign-in-form.tsx`) |
| 3 | Forgot Password | `POST /api/auth/forgot-password/initiate` | `forgot_password` | `ResetPasswordForm` (`reset-password-form.tsx`) |
| 4 | Resend OTP / Verification Email | `POST /api/auth/resend-verification` | `resend_otp` | `SignInForm`, `EmailVerificationModal`, `VerifyFailedView` |
| 5 | Organizer Registration | `POST /api/organizer/applications`, `POST /api/organizer/applications/submit` | `organizer_registration` | `ApplicationForm` (`application-form.tsx`) |
| 6 | Create Booking / Hold Resource | `POST /api/bookings`, `POST /api/v1/bookings`, `POST /api/bookings/hold`, `POST /api/v1/bookings/hold` | `create_booking` | `PriceBreakdownCard` (`price-breakdown-card.tsx` tại `/workspaces/review`) |

**Các endpoint KHÔNG gắn CAPTCHA (giữ nguyên hành vi hiện tại):**
- `POST /api/auth/google` (Google OAuth & callback)
- `GET/POST /api/auth/verify-email`, `POST /api/auth/forgot-password/verify-token`, `POST /api/auth/forgot-password/complete`, `POST /api/auth/logout`
- `POST /api/organizer/applications/draft`, `PUT /api/organizer/applications/draft`, `POST /api/organizer/applications/current/representative-name-check`, các endpoint upload/tài liệu & xét duyệt của Admin (`/api/admin/organizer-applications/**`)
- Tìm kiếm workspace công khai, xem ghế/phòng, tính giá (`POST /api/workspaces/pricing/calculate`), tạo link PayOS (`POST /api/payments/create-checkout` cho booking đã tồn tại).

---

## 6. Bảng mã lỗi chuẩn `CAPTCHA_*`

| Error Code (`errors.captcha`) | HTTP Status | Khi nào xảy ra |
| --- | --- | --- |
| `CAPTCHA_REQUIRED` | `400 Bad Request` | Thiếu hoặc rỗng `turnstileToken` |
| `CAPTCHA_INVALID` | `400 Bad Request` | Token quá dài (`> 2048`) hoặc Cloudflare từ chối (`invalid-input-response`, `bad-request`, `missing-input-response`, ...) |
| `CAPTCHA_EXPIRED` | `400 Bad Request` | Cloudflare báo `timeout-or-duplicate` hoặc `challenge_ts` vượt quá `300s` |
| `CAPTCHA_DUPLICATE` | `409 Conflict` | Token đã được gửi/sử dụng trước đó hoặc đang bị gửi trùng đồng thời |
| `CAPTCHA_ACTION_MISMATCH` | `403 Forbidden` | `action` trả về từ Cloudflare khác với action dự kiến của endpoint |
| `CAPTCHA_HOSTNAME_MISMATCH` | `403 Forbidden` | `hostname` từ Cloudflare không thuộc `TURNSTILE_ALLOWED_HOSTNAMES` |
| `CAPTCHA_SERVICE_UNAVAILABLE` | `503 Service Unavailable` | Cloudflare HTTP 5xx, timeout kết nối/đọc, JSON lỗi hoặc thiếu cấu hình khi fail-closed |

---

## 7. Ma trận cấu hình môi trường (Dev / Test / Staging / Production)

| Môi trường | FE `VITE_TURNSTILE_SITE_KEY` | BE `TURNSTILE_ENABLED` | BE `TURNSTILE_SECRET_KEY` | BE `TURNSTILE_ALLOWED_HOSTNAMES` |
| --- | --- | --- | --- | --- |
| **Local Dev** | Site Key thật (`<VITE_TURNSTILE_SITE_KEY>`) hoặc Always Pass Test Key | `true` | Secret Key thật trong `application-local.properties` | `se31capstonenexspace.vercel.app,localhost,127.0.0.1` |
| **Automated Test (CI)** | Cloudflare Test Key (`1x00000000000000000000AA`) | `true` (mock `HttpClient` / `MockMvc`) | Test Key (`1x0000000000000000000000000000000AA`) | `localhost` |
| **Staging** | Site Key Staging/Preview | `true` | Env var `TURNSTILE_SECRET_KEY` | Domain staging + preview |
| **Production** | Site Key Production (`<VITE_TURNSTILE_SITE_KEY>`) | `true` (**bắt buộc**, validator chặn khởi động nếu tắt) | Env var `TURNSTILE_SECRET_KEY` (**không dùng dummy test key**) | `se31capstonenexspace.vercel.app` (và custom domain production nếu có) |

---

## 8. Hướng dẫn Kiểm thử & Vận hành

### 8.1. Kiểm thử tự động

- **Backend (`spring-starter`)**:
  ```bash
  cd /Users/huymd/Documents/NexSpace/wt-backend/spring-starter
  ./mvnw -B test
  ```
  Các suite chuyên biệt cho Turnstile:
  - `base.api.shared.security.turnstile.TurnstileVerificationServiceImplTest` (15 test cases: hợp lệ, thiếu/rỗng, quá dài, invalid, hết hạn `challenge_ts` / `timeout-or-duplicate`, chống reuse tuần tự, chống race 8 luồng đồng thời, sai action, sai hostname, timeout retry cùng `idempotency_key` + fail-closed 503, 5xx/JSON lỗi/IOException, chặn giả mạo IP header, `TurnstileConfigurationValidator` cho production, che `secretKey` trong `toString()`).
  - `base.api.shared.security.turnstile.TurnstileProtectedEndpointsTest` & các `*ControllerTest` liên quan.

- **Frontend (`react-stater`)**:
  ```bash
  cd /Users/huymd/Documents/NexSpace/wt-frontend/react-stater
  npx tsc --noEmit
  npx oxlint src/vite-env.d.ts src/lib/turnstile.ts src/lib/turnstile.test.ts src/components/security/turnstile-widget.tsx
  npm run build
  node --experimental-strip-types --test src/lib/turnstile.test.ts mock-server/test/organizer-application-contract.test.ts
  ```

### 8.2. Kiểm thử thủ công (Checklist)

1. Gửi `curl` trực tiếp vào 6 endpoint khi thiếu `turnstileToken` -> kỳ vọng HTTP `400` với `errors.captcha = "CAPTCHA_REQUIRED"`.
2. Trên UI thực tế (`localhost:3000` hoặc `se31capstonenexspace.vercel.app`), thử đăng ký, đăng nhập, quên mật khẩu, gửi lại email xác thực, nộp hồ sơ Organizer và xác nhận Booking; sau khi submit thất bại (sai mật khẩu/lỗi nghiệp vụ), kiểm tra widget tự reset trước lần bấm tiếp theo và giữ nguyên dữ liệu form.
3. Gọi lại `POST /api/auth/login` với token đã dùng -> kỳ vọng HTTP `409` `CAPTCHA_DUPLICATE`.
4. Đăng nhập bằng Google OAuth -> không bị yêu cầu Turnstile.

### 8.3. Troubleshooting nhanh

- **`CAPTCHA_HOSTNAME_MISMATCH` khi chạy local**: Kiểm tra `TURNSTILE_ALLOWED_HOSTNAMES` trong `application-local.properties` đã có `localhost,127.0.0.1` chưa, và kiểm tra danh sách Hostname Management trên Cloudflare Dashboard cho widget có bao gồm `localhost` nếu test widget thật tại local.
- **Ứng dụng production không khởi động được**: Xem log `TurnstileConfigurationValidator` — đảm bảo đã cấu hình `TURNSTILE_ENABLED=true`, `TURNSTILE_SECRET_KEY` (khác dummy test key) và `TURNSTILE_ALLOWED_HOSTNAMES`.
- **Widget báo lỗi tải script**: Kiểm tra kết nối tới `https://challenges.cloudflare.com`, ad-blocker hoặc CSP `script-src`/`frame-src` (hệ thống hiện không đặt CSP chặn domain Cloudflare ngoại trừ endpoint tải tài liệu bảo mật riêng).

---

## 9. Đề xuất cập nhật Tài liệu SRS (Report 3)

Dưới đây là nội dung đề xuất để nhóm cập nhật vào **Report 3 — Software Requirements Specification** (không tự ý sửa trực tiếp các file `.docx` ngoài phạm vi nếu chưa được yêu cầu):

### 9.1. Cập nhật Section 3.2 — Authentication & Account Management
- Bổ sung tiền điều kiện/ràng buộc bảo mật CAPTCHA cho 4 use case: **Register Account (`register`)**, **Login bằng Email/Password (`login`)**, **Initiate Forgot Password (`forgot_password`)** và **Resend Verification Email / OTP (`resend_otp`)**.
- Ghi rõ quy tắc: `POST /api/auth/google` (Google OAuth), bước hoàn tất xác thực email/đặt lại mật khẩu qua token email và `logout` không yêu cầu CAPTCHA.
- Ghi rõ yêu cầu anti-enumeration trên **Initiate Forgot Password**: phản hồi thành công mang thông điệp trung tính sau khi CAPTCHA hợp lệ, không tiết lộ email có tồn tại hay không.

### 9.2. Cập nhật Section 3.4 — Organizer Onboarding
- Bổ sung bước xác minh Turnstile (`organizer_registration`) tại **bước nộp hồ sơ cuối cùng** (`POST /api/organizer/applications` và `POST /api/organizer/applications/submit`).
- Lưu bản nháp (`/draft`), kiểm tra tên đại diện, tải lên tài liệu xác minh và quy trình duyệt/từ chối của Admin giữ nguyên không bị gián đoạn; khi xác minh CAPTCHA thất bại/hết hạn phải bảo toàn dữ liệu người dùng đã nhập.

### 9.3. Cập nhật Section 3.10 — Booking & Reservation Management
- Bổ sung xác minh Turnstile (`create_booking`) tại bước **xác nhận tạo Booking / giữ chỗ** (`POST /api/bookings`, `POST /api/v1/bookings`, `POST /api/bookings/hold`, `POST /api/v1/bookings/hold`).
- Ghi rõ: Tìm kiếm workspace, chọn chỗ ngồi, chọn khung giờ và tính giá tạm tính không yêu cầu CAPTCHA; các lựa chọn đặt chỗ (workspace, seat, thời gian, voucher/addon) được bảo toàn nếu CAPTCHA thất bại và chỉ tạo Booking / Payment Transaction sau khi xác minh CAPTCHA hợp lệ.

### 9.4. Cập nhật Section 4 — Non-Functional Requirements (Security)
- Thêm yêu cầu **NFR-SEC-CAPTCHA**: Toàn bộ endpoint nhạy cảm bảo vệ chống bot/brute-force bằng Cloudflare Turnstile Managed Widget ở chế độ fail-closed trên production, xác minh server-side qua `challenges.cloudflare.com/turnstile/v0/siteverify`, kiểm tra thời hạn `<= 300s`, khóa tái sử dụng token một lần (anti-replay), đối chiếu `action` và `hostname` do server áp đặt, và che giấu toàn bộ secret key khỏi client và nhật ký hệ thống.
