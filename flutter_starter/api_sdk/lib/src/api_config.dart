/// Base URLs and network settings shared by every API client.
abstract final class ApiConfig {
  /// Your own backend. Set per environment at build time:
  /// `flutter run --dart-define-from-file=dart_defines/dev.json`
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );

  static const hackerNewsBaseUrl = 'https://hacker-news.firebaseio.com/v0';
  static const requestTimeout = Duration(seconds: 15);

  /// Hosts allowed over plain `http://` (local development only):
  /// `10.0.2.2` is the host machine as seen from the Android emulator.
  static const localHosts = {'localhost', '127.0.0.1', '10.0.2.2'};
}
