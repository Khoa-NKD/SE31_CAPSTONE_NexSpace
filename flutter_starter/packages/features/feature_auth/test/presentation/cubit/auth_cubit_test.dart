import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_auth/src/data/local/auth_session_controller.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/auth_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepository repository;
  late AuthSessionController sessionController;

  const user = AuthUser(
    id: 1,
    userName: 'customer',
    email: 'customer@nexspace.vn',
    fullName: 'Khách hàng',
    role: AuthUserRole.user,
    status: AuthUserStatus.active,
    verified: true,
  );
  const session = AuthSession(accessToken: 'jwt-123', user: user);

  setUp(() {
    repository = _MockAuthRepository();
    sessionController = AuthSessionController();
    when(() => repository.logout()).thenAnswer((_) async => const Ok(null));
    when(() => repository.heartbeat()).thenAnswer((_) async => const Ok(null));
  });

  blocTest<AuthCubit, AuthState>(
    'initialize restores authenticated session when stored token valid',
    build: () {
      when(
        () => repository.restoreSession(),
      ).thenAnswer((_) async => const Ok(session));
      return AuthCubit(
        repository,
        sessionController,
        heartbeatInterval: const Duration(minutes: 10),
      );
    },
    act: (cubit) => cubit.initialize(),
    expect: () => const [
      AuthState(status: AuthStatus.loading),
      AuthState(status: AuthStatus.authenticated, user: user),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'syncUser updates user display details when session changes',
    build: () {
      return AuthCubit(
        repository,
        sessionController,
        heartbeatInterval: const Duration(minutes: 10),
      );
    },
    act: (cubit) async {
      sessionController.setSession(session);
      cubit.signedIn(session);
      sessionController.syncUser(fullName: 'Tên Mới');
      await Future<void>.delayed(Duration.zero);
    },
    expect: () => [
      const AuthState(status: AuthStatus.authenticated, user: user),
      AuthState(
        status: AuthStatus.authenticated,
        user: user.copyWith(fullName: 'Tên Mới'),
      ),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'clearSession forces AuthCubit to unauthenticated state',
    build: () {
      return AuthCubit(
        repository,
        sessionController,
        heartbeatInterval: const Duration(minutes: 10),
      );
    },
    act: (cubit) async {
      sessionController.setSession(session);
      cubit.signedIn(session);
      await sessionController.clearSession();
      await Future<void>.delayed(Duration.zero);
    },
    expect: () => const [
      AuthState(status: AuthStatus.authenticated, user: user),
      AuthState(status: AuthStatus.unauthenticated),
    ],
  );
}
