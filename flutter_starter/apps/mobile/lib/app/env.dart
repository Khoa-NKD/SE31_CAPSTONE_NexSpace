import 'package:core/module.dart';

abstract final class Env {
  /// Chạy dev: `flutter run --dart-define-from-file=dart_defines/dev.local.json`
  /// Chạy prod: `flutter run --dart-define-from-file=dart_defines/prod.json`
  static const apiUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );

  static const turnstileSiteKey = String.fromEnvironment('TURNSTILE_SITE_KEY');

  static const turnstileBaseUrl = String.fromEnvironment(
    'TURNSTILE_BASE_URL',
    defaultValue: 'https://se31capstonenexspace.vercel.app',
  );

  static const googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
  );

  static AppEnvironmentConfig toCoreConfig() => const AppEnvironmentConfig(
    apiBaseUrl: apiUrl,
    turnstileSiteKey: turnstileSiteKey,
    turnstileBaseUrl: turnstileBaseUrl,
    googleServerClientId: googleServerClientId,
  );
}
