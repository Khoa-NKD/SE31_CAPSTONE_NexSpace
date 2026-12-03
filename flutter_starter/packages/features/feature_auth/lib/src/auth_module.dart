import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:dio/dio.dart';
import 'package:feature_auth/src/data/local/auth_session_controller.dart';
import 'package:feature_auth/src/data/local/google_identity_provider.dart';
import 'package:feature_auth/src/data/local/secure_token_store.dart';
import 'package:feature_auth/src/data/remote/auth_api.dart';
import 'package:feature_auth/src/data/repositories/auth_repository_impl.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/auth_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/forgot_password_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/login_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/register_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/verify_email_cubit.dart';
import 'package:feature_auth/src/presentation/pages/forgot_password_page.dart';
import 'package:feature_auth/src/presentation/pages/login_page.dart';
import 'package:feature_auth/src/presentation/pages/register_page.dart';
import 'package:feature_auth/src/presentation/pages/verify_email_page.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:network/network.dart';

class AuthModule implements FeatureModule {
  const AuthModule();

  @override
  void registerDependencies(GetIt getIt) {
    final sessionController = AuthSessionController();
    final env = getIt<AppEnvironmentConfig>();
    getIt
      ..registerLazySingleton<TokenStore>(SecureTokenStore.new)
      ..registerSingleton<AuthSessionController>(sessionController)
      ..registerSingleton<SessionReader>(sessionController)
      ..registerSingleton<SessionUpdater>(sessionController)
      ..registerLazySingleton<GoogleIdentityProvider>(
        () => GoogleIdentityProviderImpl(
          serverClientId: env.googleServerClientId,
        ),
      )
      ..registerLazySingleton(() => AuthApi(getIt<Dio>()))
      ..registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
          getIt<AuthApi>(),
          getIt<TokenStore>(),
          getIt<AuthSessionController>(),
          getIt<GoogleIdentityProvider>(),
        ),
      )
      ..registerLazySingleton(
        () => AuthCubit(getIt<AuthRepository>(), getIt<SessionReader>()),
      )
      ..registerLazySingleton<SessionLogoutHandler>(
        () => _AuthCubitLogoutAdapter(getIt<AuthCubit>()),
      )
      ..registerFactory(() => LoginCubit(getIt<AuthRepository>()))
      ..registerFactory(() => RegisterCubit(getIt<AuthRepository>()))
      ..registerFactory(() => VerifyEmailCubit(getIt<AuthRepository>()))
      ..registerFactory(() => ForgotPasswordCubit(getIt<AuthRepository>()));
  }

  @override
  List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) =>
          LoginPage(redirectTo: state.uri.queryParameters['redirect']),
    ),
    GoRoute(
      path: AppRoutes.register,
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: AppRoutes.verifyEmail,
      builder: (context, state) =>
          VerifyEmailPage(email: state.uri.queryParameters['email'] ?? ''),
    ),
    GoRoute(
      path: AppRoutes.forgotPassword,
      builder: (context, state) =>
          ForgotPasswordPage(initialToken: state.uri.queryParameters['token']),
    ),
  ];
}

class _AuthCubitLogoutAdapter implements SessionLogoutHandler {
  const _AuthCubitLogoutAdapter(this._authCubit);

  final AuthCubit _authCubit;

  @override
  Future<void> logout() => _authCubit.logout();
}
