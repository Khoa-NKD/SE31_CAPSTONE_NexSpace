# NexSpace Mobile (Flutter Workspace)

Workspace Flutter đa module tuân theo `flutter-cubit-architecture` (`apps/mobile` + `packages/{core,network,ui_kit,features/*}`).

## Cấu trúc

```text
flutter_starter/
├── pubspec.yaml                  # Pub workspace (SDK ^3.6.0)
├── analysis_options.yaml         # Lint dùng chung (always_use_package_imports, implementation_imports)
├── tool/                         # gen.sh / gen.ps1, test.sh / test.ps1
├── apps/
│   └── mobile/                   # App shell (Android/iOS/Web runners, Env, get_it, GoRouter, modules)
└── packages/
    ├── core/                     # Result, Failure, SessionReader, FeatureModule, AppRoutes, getIt
    ├── network/                  # createDio (HTTPS guard), AuthInterceptor, ApiResponse, PagedResponse, guard()
    ├── ui_kit/                   # Theme, LoadingView, ErrorView, EmptyView
    └── features/
        └── feature_auth/         # AuthModule (SecureTokenStore, AuthApi, LoginCubit)
```

## Chạy & Kiểm tra

```powershell
flutter pub get
.\tool\gen.ps1
.\check.ps1
```

Chạy app với `dart_defines`:

```powershell
cd apps/mobile
flutter run --dart-define-from-file=dart_defines/dev.json
flutter run --dart-define-from-file=dart_defines/prod.json
```
