import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettingsCubit extends Cubit<AppSettingsSnapshot>
    implements AppSettingsController {
  AppSettingsCubit(this._prefs)
    : super(
        AppSettingsSnapshot(
          theme: _readTheme(_prefs.getString(_themeKey)),
          locale: _readLocale(_prefs.getString(_localeKey)),
        ),
      );

  static const _themeKey = 'nexspace.theme';
  static const _localeKey = 'nexspace.locale';

  final SharedPreferences _prefs;

  @override
  AppSettingsSnapshot get current => state;

  @override
  Stream<AppSettingsSnapshot> get changes => stream;

  @override
  Future<void> setTheme(AppThemePreference theme) async {
    await _prefs.setString(_themeKey, theme.name);
    if (isClosed) return;
    emit(AppSettingsSnapshot(theme: theme, locale: state.locale));
  }

  @override
  Future<void> setLocale(AppLocalePreference locale) async {
    await _prefs.setString(_localeKey, locale.name);
    if (isClosed) return;
    emit(AppSettingsSnapshot(theme: state.theme, locale: locale));
  }

  ThemeMode get themeMode => switch (state.theme) {
    AppThemePreference.system => ThemeMode.system,
    AppThemePreference.light => ThemeMode.light,
    AppThemePreference.dark => ThemeMode.dark,
  };

  Locale get flutterLocale => switch (state.locale) {
    AppLocalePreference.vi => const Locale('vi'),
    AppLocalePreference.en => const Locale('en'),
  };

  static AppThemePreference _readTheme(String? raw) => switch (raw) {
    'light' => AppThemePreference.light,
    'dark' => AppThemePreference.dark,
    _ => AppThemePreference.system,
  };

  static AppLocalePreference _readLocale(String? raw) => switch (raw) {
    'en' => AppLocalePreference.en,
    _ => AppLocalePreference.vi,
  };
}
