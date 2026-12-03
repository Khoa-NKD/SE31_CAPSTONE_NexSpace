import 'package:flutter/foundation.dart';

enum AppThemePreference { system, light, dark }

enum AppLocalePreference { vi, en }

@immutable
final class AppSettingsSnapshot {
  const AppSettingsSnapshot({
    this.theme = AppThemePreference.system,
    this.locale = AppLocalePreference.vi,
  });

  final AppThemePreference theme;
  final AppLocalePreference locale;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppSettingsSnapshot &&
          other.theme == theme &&
          other.locale == locale;

  @override
  int get hashCode => Object.hash(theme, locale);
}

abstract interface class AppSettingsController {
  AppSettingsSnapshot get current;
  Stream<AppSettingsSnapshot> get changes;
  Future<void> setTheme(AppThemePreference theme);
  Future<void> setLocale(AppLocalePreference locale);
}
