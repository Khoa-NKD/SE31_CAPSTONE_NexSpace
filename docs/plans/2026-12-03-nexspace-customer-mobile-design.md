# NexSpace Customer Mobile App — Full-Stack Design & Implementation Plan

> **Branch**: `feature/mobile-dev-20261203` (tách từ `feature/mobile`)  
> **Workspace**: `D:\SE31_CAPSTONE_NexSpace_Mobile\flutter_starter`  
> **Standards**: `flutter-cubit-architecture` (`apps/mobile` + `packages/{core,network,ui_kit,features/*}`), đồng bộ tuyệt đối `spring-starter` (BE), `react-stater` (FE) và Flyway `V1`–`V35` (DB).

---

## 1. Các quyết định kiến trúc Mobile đã chốt

1. **Auth, Google Sign-In & Cloudflare Turnstile**:
   - Cấu hình linh hoạt qua `--dart-define-from-file` (`API_BASE_URL`, `GOOGLE_SERVER_CLIENT_ID`, `TURNSTILE_SITE_KEY`, `TURNSTILE_BASE_URL`).
   - Hỗ trợ Turnstile WebView widget khi `TURNSTILE_SITE_KEY` được cấu hình (trên dev local chạy được ngay khi BE tắt `TURNSTILE_ENABLED=false` hoặc dùng test key).
   - Google Sign-In lấy `idToken` gửi `POST /api/auth/google`, xử lý đầy đủ trường hợp `requiresVerification == true` (mở màn chờ xác thực + polling `/api/auth/verification-status` + resend).
2. **Bản đồ & Sơ đồ chỗ ngồi**:
   - Bản đồ địa điểm lân cận: OpenStreetMap (`flutter_map` + `latlong2`, miễn phí, không cần API key) + GPS (`geolocator`).
   - Sơ đồ tầng chọn chỗ ngồi: 2D tương tác zoom/pan (`InteractiveViewer` + `CustomPainter` render theo tọa độ/kích thước/xoay từ `/api/v1/public/workspaces/{id}/floor-maps` + trạng thái real-time qua SSE `/api/public/availability/stream`).
3. **Thanh toán PayOS**:
   - Màn hình **Native VietQR** trong app (hiển thị QR từ `qrCode`, thông tin tài khoản, nội dung CK, countdown đồng bộ `serverTime`, polling `/payment-status`) kèm nút mở `checkoutUrl` PayOS trong In-App WebView / trình duyệt ngoài và nút hủy phiên thanh toán.
4. **Phạm vi & Lộ trình 5 Phase (làm đủ toàn bộ chức năng Customer giống Web)**:

---

## 2. Sơ đồ Modules & Lộ trình 5 Phase

Mỗi module độc lập hoàn toàn (`feature_a` không import `feature_b`), giao tiếp chỉ qua `core` (`AppRoutes`, `SessionReader`, `AuthEventBus` nếu cần) và `getIt`:

### Phase 1 — `feature_auth` (hoàn thiện) + `feature_profile`
- **Auth (`feature_auth`)**:
  - Sign In (`/api/auth/login`), Sign Up (`/api/auth/register`), Google OAuth (`/api/auth/google`), Logout (`/api/auth/logout`).
  - Email Verification Waiting + Polling (`/api/auth/verification-status`) + Direct Verify (`/api/auth/verify-email`) + Resend Verification (`/api/auth/resend-verification`).
  - Forgot Password 3 bước (`/api/auth/forgot-password/initiate`, `/verify-token`, `/complete`).
  - Global `AuthCubit` (`registerLazySingleton`), `SessionReader` + `TokenStore` (`SecureTokenStore`), `GoRouter` redirect + heartbeat (`/api/auth/heartbeat`), Turnstile WebView helper widget (khi `TURNSTILE_SITE_KEY` không rỗng).
- **Profile, Settings & Preferences (`feature_profile`)**:
  - Xem/cập nhật hồ sơ (`/api/users/me` JSON & Multipart upload avatar, xóa avatar `/api/users/me/avatar`).
  - Đổi mật khẩu (`/api/auth/change-password`), Tự xóa tài khoản (`/api/users/me` `DELETE`).
  - Customer Preferences (`/api/customer-preferences/me` `GET`/`POST`/`PUT`/`DELETE`).
  - Các trang thông tin tĩnh (About, Privacy Policy, Terms of Service) & Language/Theme switcher.

### Phase 2 — `feature_workspaces`
- **Landing Page**: Hero search card, Featured Workspaces (`/api/v1/public/workspaces/featured`), Nearby Workspaces (`/nearby`), Categories, How it works.
- **Discovery & Search**:
  - Search suggestions (`/suggestions`), Search Calendar (`/search-calendar`), danh sách có phân trang (`PagedResponse`), lọc nâng cao (city/district, category, resourceCategories, date/time slot, price range, minRating, amenities `/api/amenities`, sortBy allowlist).
  - GPS Nearby + Bản đồ OpenStreetMap (`flutter_map`) với markers & preview card.
  - Saved Searches (`/api/customer/saved-searches` `GET`/`POST`/`DELETE`).
- **Workspace Detail**:
  - Photo gallery, Share, Save Favorite (`/api/v1/customer/favorites` `GET`, `/ids`, `PUT /{id}`, `DELETE /{id}` + màn Favorites riêng), Info, Operating Hours (`/operating-hours`), Holiday Notice (`holidayClosure`/`holidayPeriods`), Amenities, Reviews (`/reviews` + toggle helpful), Public Floor Map preview, Date/Time picker dẫn sang chọn ghế.

### Phase 3 — `feature_booking`
- **Floor Map & Seat/Room Selection**:
  - Load sơ đồ tầng (`/api/v1/public/workspaces/{id}/floor-maps`) + chi tiết tài nguyên (`/resources/{resourceId}`).
  - Kiểm tra availability theo khung giờ (`/api/v1/public/workspaces/{id}/availability`, `/api/public/availability/{desks,rooms}`) + **SSE Live Stream** (`/api/public/availability/stream?workspaceId=...`).
  - Sơ đồ 2D zoom/pan (`InteractiveViewer` + `CustomPainter`) + chế độ List View, legend màu trạng thái (`AVAILABLE`, `HOLDING`, `BOOKED`, `LOCKED`, `MAINTENANCE`, `DISABLED`), lọc phòng/bàn.
- **Booking Review & Temporary Hold**:
  - Tính giá real-time (`/api/v1/bookings/calculate-price`) + chọn Add-ons (`PATCH /api/v1/bookings/{id}/addons` hoặc truyền `amenityIds`).
  - Giữ chỗ tạm thời (`POST /api/v1/bookings/hold`, `GET /hold`, `GET /hold/quota`, `POST /{id}/release-hold`) với countdown đồng bộ `serverTime`, `isReused`, bắt lỗi `409 ConflictFailure`, cảnh báo anti-hoarding (`remainingHoldAttempts`, `isBookingSuspended`).
  - Tạo đơn (`POST /api/v1/bookings`) kèm Turnstile nếu bật.
- **Confirmation, My Bookings, History & Refunds**:
  - Trang xác nhận + **Smart QR Check-in Pass** (`qr_flutter` / `qrTokenHash`).
  - Danh sách đơn (`/api/v1/bookings/my` / `/api/v1/customer/bookings`, lọc theo `BookingStatus`), chi tiết đơn.
  - Cancellation Preview (`/api/v1/bookings/{id}/cancellation-preview`) + Hủy đơn (`/cancel` kèm thông tin ngân hàng hoàn tiền) + Cập nhật ngân hàng hoàn tiền (`/refund-bank-info`), danh sách hoàn tiền (`/api/v1/customer/refunds`).

### Phase 4 — `feature_payment`
- Khởi tạo thanh toán PayOS (`POST /api/v1/customer/bookings/{id}/payments`) và khôi phục phiên pending (`/bookings/current-pending`).
- Màn hình Native VietQR (hiển thị QR, số tài khoản, số tiền, nội dung CK, countdown, nút mở `checkoutUrl` bằng In-App WebView/Browser) + polling `/payment-status` + hủy thanh toán (`/payments/{orderCode}/cancel`).
- Lịch sử giao dịch (`/api/v1/customer/payments`) và Hóa đơn điện tử (`/receipt` URL + `/receipt/download` tải/mở PDF).

### Phase 5 — `feature_engagement` (Notifications, Booking Chat & NexBot AI)
- **Notifications**: Danh sách unread-first (`/api/v1/customer/notifications`), badge đếm chưa đọc (`/unread-count`), đánh dấu đã đọc (`/{id}/read`, `/batch-read`, `/read-all`), điều hướng sâu qua `AppRoutes` khi bấm thông báo, clear state khi đổi tài khoản.
- **Booking Chat**: Danh sách hội thoại (`/api/v1/chat/conversations`), chi tiết tin nhắn phân trang, gửi tin nhắn, đánh dấu đã đọc, kết nối STOMP WebSocket (`/ws-chat`) nhận tin nhắn real-time, hỗ trợ AI smart-replies/tone nếu cần.
- **NexBot AI Assistant**: Nút trợ lý nổi / màn chat (`/api/v1/public/chat`), hiển thị phản hồi markdown + liên kết điều hướng trực tiếp trong app (`AppRoutes`) tới workspace/chỗ ngồi gợi ý.

---

## 3. Verification Gate cho mọi Phase

Mỗi phase chỉ được báo hoàn thành khi pass 100%:
1. Đối chiếu DTO/Enum với `D:\SE31_CAPSTONE_NexSpace_BE\spring-starter` và `D:\SE31_CAPSTONE_NexSpace\react-stater`.
2. `.\tool\gen.ps1` (`build_runner` sạch, 0 lỗi).
3. `dart format --output=none --set-exit-if-changed apps packages`.
4. `flutter analyze --no-pub` (`No issues found!`).
5. `.\tool\test.ps1` (`flutter test --no-pub`: 100% pass cho Cubit `bloc_test`, Repository JSON/error mapping, Models và Widgets).
