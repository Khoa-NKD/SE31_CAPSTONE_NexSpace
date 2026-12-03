import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:dio/dio.dart';
import 'package:mobile/app/app_settings_cubit.dart';
import 'package:mobile/app/env.dart';
import 'package:mobile/app/modules.dart';
import 'package:network/network.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> configureDependencies({
  SharedPreferences? sharedPreferences,
  AppEnvironmentConfig? environmentConfig,
}) async {
  final prefs = sharedPreferences ?? await SharedPreferences.getInstance();
  final settingsCubit = AppSettingsCubit(prefs);
  final env = environmentConfig ?? Env.toCoreConfig();

  getIt
    ..registerSingleton<AppEnvironmentConfig>(env)
    ..registerSingleton<AppSettingsCubit>(settingsCubit)
    ..registerSingleton<AppSettingsController>(settingsCubit)
    ..registerLazySingleton<Dio>(
      () => createDio(
        baseUrl: env.apiBaseUrl,
        tokenStore: getIt<TokenStore>(),
        onUnauthorized: () => getIt<SessionUpdater>().clearSession(),
      ),
    );

  for (final module in modules) {
    module.registerDependencies(getIt);
  }
}
