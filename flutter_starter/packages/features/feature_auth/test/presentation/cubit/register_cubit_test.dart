import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/register_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/register_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepository repository;

  const createdUser = AuthUser(
    id: 10,
    userName: 'nexuser',
    email: 'nexuser@gmail.com',
    firstName: 'Nguyễn',
    role: AuthUserRole.user,
    status: AuthUserStatus.active,
    verified: false,
  );

  setUp(() => repository = _MockAuthRepository());

  blocTest<RegisterCubit, RegisterState>(
    'rejects invalid form fields before calling repository',
    build: () => RegisterCubit(repository),
    act: (cubit) async {
      cubit.userNameChanged('ab');
      await cubit.submitted();
    },
    verify: (_) {
      verifyNever(
        () => repository.register(
          userName: any(named: 'userName'),
          email: any(named: 'email'),
          password: any(named: 'password'),
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
          phone: any(named: 'phone'),
          turnstileToken: any(named: 'turnstileToken'),
        ),
      );
    },
    expect: () => const [
      RegisterState(userName: 'ab'),
      RegisterState(
        userName: 'ab',
        status: RegisterStatus.failure,
        fieldErrors: {
          'userName': 'Tên đăng nhập từ 3 đến 100 ký tự',
          'email': 'Email không được để trống',
          'password': 'Mật khẩu không được để trống',
          'firstName': 'Họ và tên đệm không được để trống',
        },
        errorMessage: 'Tên đăng nhập từ 3 đến 100 ký tự',
      ),
    ],
  );

  blocTest<RegisterCubit, RegisterState>(
    'submitted valid data transitions loading → success',
    build: () {
      when(
        () => repository.register(
          userName: 'nexuser',
          email: 'nexuser@gmail.com',
          password: 'password123',
          firstName: 'Nguyễn',
          lastName: null,
          phone: null,
          turnstileToken: any(named: 'turnstileToken'),
        ),
      ).thenAnswer((_) async => const Ok(createdUser));
      return RegisterCubit(repository);
    },
    act: (cubit) async {
      cubit.userNameChanged('nexuser');
      cubit.emailChanged('nexuser@gmail.com');
      cubit.passwordChanged('password123');
      cubit.firstNameChanged('Nguyễn');
      await cubit.submitted();
    },
    expect: () => const [
      RegisterState(userName: 'nexuser'),
      RegisterState(userName: 'nexuser', email: 'nexuser@gmail.com'),
      RegisterState(
        userName: 'nexuser',
        email: 'nexuser@gmail.com',
        password: 'password123',
      ),
      RegisterState(
        userName: 'nexuser',
        email: 'nexuser@gmail.com',
        password: 'password123',
        firstName: 'Nguyễn',
      ),
      RegisterState(
        userName: 'nexuser',
        email: 'nexuser@gmail.com',
        password: 'password123',
        firstName: 'Nguyễn',
        status: RegisterStatus.loading,
      ),
      RegisterState(
        userName: 'nexuser',
        email: 'nexuser@gmail.com',
        password: 'password123',
        firstName: 'Nguyễn',
        status: RegisterStatus.success,
        createdUser: createdUser,
      ),
    ],
  );
}
