import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/login_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/login_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepository repository;
  const session = AuthSession(
    accessToken: 'jwt-123',
    user: AuthUser(
      id: 1,
      userName: 'customer',
      email: 'customer@nexspace.vn',
      role: AuthUserRole.user,
      status: AuthUserStatus.active,
      verified: true,
    ),
  );

  setUp(() => repository = _MockAuthRepository());

  blocTest<LoginCubit, LoginState>(
    'submitted thành công: loading → success',
    build: () {
      when(
        () => repository.login(
          username: 'customer@nexspace.vn',
          password: 'secret',
          turnstileToken: any(named: 'turnstileToken'),
        ),
      ).thenAnswer((_) async => const Ok(session));
      return LoginCubit(repository);
    },
    act: (cubit) async {
      cubit.usernameChanged('customer@nexspace.vn');
      cubit.passwordChanged('secret');
      await cubit.submitted();
    },
    expect: () => const [
      LoginState(username: 'customer@nexspace.vn'),
      LoginState(username: 'customer@nexspace.vn', password: 'secret'),
      LoginState(
        username: 'customer@nexspace.vn',
        password: 'secret',
        status: LoginStatus.loading,
      ),
      LoginState(
        username: 'customer@nexspace.vn',
        password: 'secret',
        status: LoginStatus.success,
        session: session,
      ),
    ],
  );

  blocTest<LoginCubit, LoginState>(
    'submitted thất bại: loading → failure',
    build: () {
      when(
        () => repository.login(
          username: 'customer@nexspace.vn',
          password: 'wrong',
          turnstileToken: any(named: 'turnstileToken'),
        ),
      ).thenAnswer(
        (_) async => const Err(UnauthorizedFailure('Sai thông tin')),
      );
      return LoginCubit(repository);
    },
    act: (cubit) async {
      cubit.usernameChanged('customer@nexspace.vn');
      cubit.passwordChanged('wrong');
      await cubit.submitted();
    },
    expect: () => const [
      LoginState(username: 'customer@nexspace.vn'),
      LoginState(username: 'customer@nexspace.vn', password: 'wrong'),
      LoginState(
        username: 'customer@nexspace.vn',
        password: 'wrong',
        status: LoginStatus.loading,
      ),
      LoginState(
        username: 'customer@nexspace.vn',
        password: 'wrong',
        status: LoginStatus.failure,
        errorMessage: 'Sai thông tin',
      ),
    ],
  );
}
