import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/auth_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/login_cubit.dart';
import 'package:feature_auth/src/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _FakeSessionReader implements SessionReader {
  @override
  Stream<SessionSnapshot> get changes => const Stream.empty();

  @override
  SessionSnapshot get current => const SessionSnapshot();

  @override
  bool get isAuthenticated => false;

  @override
  String? get role => null;

  @override
  String? get userId => null;
}

void main() {
  late _MockAuthRepository repository;

  setUp(() async {
    await getIt.reset();
    repository = _MockAuthRepository();
    getIt
      ..registerSingleton<AppEnvironmentConfig>(
        const AppEnvironmentConfig(
          apiBaseUrl: 'https://api.example.com',
          googleServerClientId: 'test-google-client-id',
        ),
      )
      ..registerFactory(() => LoginCubit(repository));
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('LoginPage renders credentials fields and Google button', (
    tester,
  ) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => AuthCubit(repository, _FakeSessionReader()),
        child: const MaterialApp(home: LoginPage()),
      ),
    );

    expect(find.text('Chào mừng trở lại'), findsOneWidget);
    expect(find.text('Email hoặc tên đăng nhập'), findsOneWidget);
    expect(find.text('Mật khẩu'), findsOneWidget);
    expect(find.text('Tiếp tục với Google'), findsOneWidget);
    expect(find.text('Quên mật khẩu?'), findsOneWidget);
  });
}
