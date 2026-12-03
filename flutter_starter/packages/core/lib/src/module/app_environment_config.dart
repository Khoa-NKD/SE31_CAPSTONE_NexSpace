class AppEnvironmentConfig {
  const AppEnvironmentConfig({
    required this.apiBaseUrl,
    this.turnstileSiteKey = '',
    this.turnstileBaseUrl = 'https://localhost',
    this.googleServerClientId = '',
  });

  final String apiBaseUrl;
  final String turnstileSiteKey;
  final String turnstileBaseUrl;
  final String googleServerClientId;

  bool get hasTurnstile => turnstileSiteKey.trim().isNotEmpty;
  bool get hasGoogleSignIn => googleServerClientId.trim().isNotEmpty;
}
