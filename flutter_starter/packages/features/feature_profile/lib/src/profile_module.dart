import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:dio/dio.dart';
import 'package:feature_profile/src/data/remote/preferences_api.dart';
import 'package:feature_profile/src/data/remote/profile_api.dart';
import 'package:feature_profile/src/data/repositories/preferences_repository_impl.dart';
import 'package:feature_profile/src/data/repositories/profile_repository_impl.dart';
import 'package:feature_profile/src/domain/repositories/preferences_repository.dart';
import 'package:feature_profile/src/domain/repositories/profile_repository.dart';
import 'package:feature_profile/src/presentation/cubit/change_password_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/preferences_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/profile_cubit.dart';
import 'package:feature_profile/src/presentation/pages/change_password_page.dart';
import 'package:feature_profile/src/presentation/pages/edit_profile_page.dart';
import 'package:feature_profile/src/presentation/pages/preferences_page.dart';
import 'package:feature_profile/src/presentation/pages/profile_page.dart';
import 'package:feature_profile/src/presentation/pages/settings_page.dart';
import 'package:feature_profile/src/presentation/pages/static_info_page.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class ProfileModule implements FeatureModule {
  const ProfileModule();

  @override
  void registerDependencies(GetIt getIt) {
    getIt
      ..registerLazySingleton(() => ProfileApi(getIt<Dio>()))
      ..registerLazySingleton(() => PreferencesApi(getIt<Dio>()))
      ..registerLazySingleton<ProfileRepository>(
        () =>
            ProfileRepositoryImpl(getIt<ProfileApi>(), getIt<SessionUpdater>()),
      )
      ..registerLazySingleton<PreferencesRepository>(
        () => PreferencesRepositoryImpl(getIt<PreferencesApi>()),
      )
      ..registerFactory(() => ProfileCubit(getIt<ProfileRepository>()))
      ..registerFactory(() => ChangePasswordCubit(getIt<ProfileRepository>()))
      ..registerFactory(() => PreferencesCubit(getIt<PreferencesRepository>()));
  }

  @override
  List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.profile,
      builder: (context, state) => const ProfilePage(),
    ),
    GoRoute(
      path: AppRoutes.editProfile,
      builder: (context, state) => const EditProfilePage(),
    ),
    GoRoute(
      path: AppRoutes.changePassword,
      builder: (context, state) => const ChangePasswordPage(),
    ),
    GoRoute(
      path: AppRoutes.preferences,
      builder: (context, state) => const PreferencesPage(),
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsPage(),
    ),
    GoRoute(
      path: AppRoutes.about,
      builder: (context, state) =>
          const StaticInfoPage(kind: StaticInfoKind.about),
    ),
    GoRoute(
      path: AppRoutes.privacyPolicy,
      builder: (context, state) =>
          const StaticInfoPage(kind: StaticInfoKind.privacy),
    ),
    GoRoute(
      path: AppRoutes.termsOfService,
      builder: (context, state) =>
          const StaticInfoPage(kind: StaticInfoKind.terms),
    ),
  ];
}
