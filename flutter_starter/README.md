# Flutter Starter

Khung dự án Flutter nhiều package, dựng lại theo cấu trúc của
[GeekyAnts/flutter-starter](https://github.com/GeekyAnts/flutter-starter)
nhưng dùng công cụ hiện tại: Flutter 3.50, Dart 3.14, pub workspace, BLoC 9.

App mẫu: đọc danh sách **tin nổi bật Hacker News** (API công khai, không cần
key), có phân trang, kéo để làm mới, báo lỗi và thử lại, màn chi tiết.

## Cấu trúc

```
flutter_starter/
├── pubspec.yaml        # pub workspace: một lần `flutter pub get` cho cả 3 package
├── api_sdk/            # Tầng mạng (Dart thuần, không Flutter)
│   └── lib/src/        # ApiClient, ApiException, HackerNewsApi
├── shared/             # Tầng nghiệp vụ (Dart thuần, không Flutter)
│   └── lib/src/stories/
│       ├── models/     # Story (kiểm tra dữ liệu từ API)
│       ├── bloc/       # StoriesBloc, events, state
│       └── story_repository.dart
└── app/                # Tầng giao diện (Flutter)
    └── lib/src/
        ├── config/     # màu, theme, chuỗi hiển thị
        ├── routes/     # điều hướng
        ├── screens/    # home, story_detail
        ├── widgets/    # widget dùng chung
        └── utils/
```

Chiều phụ thuộc chỉ đi một hướng: **app → shared → api_sdk**.
(Repo gốc để `api_sdk` và `shared` phụ thuộc vòng lẫn nhau; ở đây đã bỏ.)

- `api_sdk` chỉ biết HTTP và JSON. Mọi lỗi đều là `ApiException`
  (`NetworkException`, `HttpStatusException`, `ResponseFormatException`).
- `shared` biến JSON thành model, giữ state trong BLoC. Không có chuỗi giao
  diện: lỗi được trả về dạng enum `StoriesError`.
- `app` chỉ hiển thị. Chuỗi tiếng Việt nằm hết trong `AppStrings`.

## Chạy

Cần Flutter 3.50+ trong PATH.

```powershell
flutter pub get
cd app
flutter run --dart-define-from-file=dart_defines/dev.json    # backend dev
flutter run --dart-define-from-file=dart_defines/prod.json   # backend thật
```

Không truyền file nào thì `API_BASE_URL` mặc định là `https://api.example.com`
(app mẫu Hacker News vẫn chạy được, vì nó dùng client riêng).

## Kiểm tra

```powershell
./check.ps1            # Windows
./check.sh             # macOS / Linux
```

Script chạy: kiểm tra format, `dart analyze --fatal-infos`, rồi test cả 3 package.

## Nối API của bạn

### 1. Đặt địa chỉ backend

Sửa `app/dart_defines/dev.json` và `prod.json`:

```json
{ "API_BASE_URL": "https://api.cua-ban.com/v1" }
```

- `ApiClient` chỉ nhận `https://`, nên token không bao giờ bị gửi đi dạng chưa mã hoá.
- `http://` chỉ được phép với `localhost`, `127.0.0.1` và `10.0.2.2`. Địa chỉ
  `10.0.2.2` là máy tính của bạn khi nhìn từ máy ảo Android.
- Bản Android debug đã mở sẵn HTTP cho riêng các host đó, cấu hình ở
  `android/app/src/debug/res/xml/network_security_config.xml`.

### 2. Viết lớp gọi API trong `api_sdk`

`ApiClient` có sẵn `getJson`, `postJson`, `putJson`, `patchJson`, `deleteJson`.
Mỗi hàm nhận `query:` (và `body:` nếu cần) rồi trả về JSON đã giải mã:

```dart
class UserApi {
  UserApi(this._client);
  final ApiClient _client;

  Future<Object?> fetchMe() => _client.getJson('/me');
  Future<Object?> search(String q) => _client.getJson('/users', query: {'q': q});
  Future<Object?> update(int id, Map<String, Object?> data) =>
      _client.patchJson('/users/$id', body: data);
}
```

`ApiClient` tự lo các phần chung:
- Gửi header `Authorization: Bearer <token>` khi đã có token.
- Gửi `Content-Type: application/json` khi request có body.
- Đặt timeout 15 giây cho mỗi request.
- Đổi mọi lỗi thành `ApiException`.

| Lỗi | Khi nào |
|---|---|
| `NetworkException` | mất mạng, timeout, lỗi TLS |
| `UnauthorizedException` | 401: token hết hạn hoặc sai, nên đăng xuất |
| `HttpStatusException` | các mã khác 2xx. `responseBody` chứa lỗi validate (400/422) |
| `ResponseFormatException` | server trả về dữ liệu không phải JSON |

### 3. Token đăng nhập

`main.dart` đã nối sẵn `SecureTokenStorage` (Keychain trên iOS, bộ nhớ mã hoá
trên Android) làm nguồn token cho `ApiClient`:

```dart
final tokens = context.read<TokenStorage>();
await tokens.saveAccessToken(loginResponse.token);   // sau khi đăng nhập
await tokens.clear();                                // khi đăng xuất / gặp 401
```

Mỗi request đều đọc lại token, nên đăng nhập hoặc đăng xuất có tác dụng ngay.

### 4. Lấy client trong app

`ApiClient` và `TokenStorage` đã được cung cấp ở gốc app:

```dart
final api = UserApi(context.read<ApiClient>());
```

## Thêm một tính năng mới

1. `api_sdk`: thêm endpoint (trả JSON thô).
2. `shared`: thêm model + repository + bloc trong `lib/src/<tính năng>/`,
   export ở `lib/shared.dart`, viết test bằng `bloc_test` + `mocktail`.
3. `app`: thêm màn hình trong `lib/src/screens/`, khai báo route trong
   `app_router.dart`, chuỗi trong `app_strings.dart`.
