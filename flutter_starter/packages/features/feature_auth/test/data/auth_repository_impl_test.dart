import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:feature_auth/src/data/local/auth_session_controller.dart';
import 'package:feature_auth/src/data/local/google_identity_provider.dart';
import 'package:feature_auth/src/data/models/auth_requests.dart';
import 'package:feature_auth/src/data/models/auth_response_model.dart';
import 'package:feature_auth/src/data/models/auth_responses.dart';
import 'package:feature_auth/src/data/models/login_request.dart';
import 'package:feature_auth/src/data/remote/auth_api.dart';
import 'package:feature_auth/src/data/repositories/auth_repository_impl.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockAuthApi extends Mock implements AuthApi {}

class _MockTokenStore extends Mock implements TokenStore {}

class _MockGoogleIdentity extends Mock implements GoogleIdentityProvider {}

void main() {
  late _MockAuthApi api;
  late _MockTokenStore tokenStore;
  late AuthSessionController sessionController;
  late _MockGoogleIdentity googleIdentity;
  late AuthRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(const LoginRequest(username: '', password: ''));
    registerFallbackValue(const GoogleAuthRequest(idToken: ''));
  });

  setUp(() {
    api = _MockAuthApi();
    tokenStore = _MockTokenStore();
    sessionController = AuthSessionController();
    googleIdentity = _MockGoogleIdentity();
    repository = AuthRepositoryImpl(
      api,
      tokenStore,
      sessionController,
      googleIdentity,
    );
    when(() => tokenStore.write(any())).thenAnswer((_) async {});
    when(() => tokenStore.clear()).thenAnswer((_) async {});
    when(() => tokenStore.read()).thenAnswer((_) async => null);
    when(() => googleIdentity.signOut()).thenAnswer((_) async {});
  });

  test(
    'login parses camelCase response, writes token and updates SessionReader',
    () async {
      final model = AuthResponseModel.fromJson({
        'accessToken': 'jwt-token',
        'user': {
          'id': 7,
          'userName': 'customer1',
          'email': 'c1@nexspace.vn',
          'fullName': 'Nguyễn Văn A',
          'role': 'USER',
          'status': 'ACTIVE',
          'verified': true,
        },
      });
      when(
        () => api.login(any()),
      ).thenAnswer((_) async => ApiResponse(data: model));

      final result = await repository.login(
        username: 'c1@nexspace.vn',
        password: 'secret',
      );

      expect(
        result,
        isA<Ok<AuthSession>>().having(
          (r) => r.value.user.role,
          'role',
          AuthUserRole.user,
        ),
      );
      verify(() => tokenStore.write('jwt-token')).called(1);
      expect(sessionController.isAuthenticated, isTrue);
      expect(sessionController.userId, '7');
      expect(sessionController.role, 'USER');
    },
  );

  test(
    'loginWithGoogle handles email verification gate for new Google user',
    () async {
      when(
        () => googleIdentity.obtainIdToken(),
      ).thenAnswer((_) async => 'google-id-token');
      when(() => api.loginWithGoogle(any())).thenAnswer(
        (_) async => ApiResponse(
          data: GoogleAuthResponseModel.fromJson({
            'requiresVerification': true,
            'email': 'newuser@gmail.com',
            'message': 'Cần xác thực email',
          }),
        ),
      );

      final result = await repository.loginWithGoogle();

      expect(
        result,
        isA<Ok<GoogleAuthOutcome>>()
            .having((r) => r.value.requiresVerification, 'requiresVerify', true)
            .having((r) => r.value.email, 'email', 'newuser@gmail.com'),
      );
      verifyNever(() => tokenStore.write(any()));
      expect(sessionController.isAuthenticated, isFalse);
    },
  );

  test('network error returns NetworkFailure', () async {
    when(() => api.login(any())).thenThrow(
      DioException.connectionError(
        requestOptions: RequestOptions(path: '/api/auth/login'),
        reason: 'offline',
      ),
    );

    final result = await repository.login(
      username: 'c1@nexspace.vn',
      password: 'secret',
    );

    expect(
      result,
      isA<Err<AuthSession>>().having(
        (r) => r.failure,
        'failure',
        isA<NetworkFailure>(),
      ),
    );
  });
}
