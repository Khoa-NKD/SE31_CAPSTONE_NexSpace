import 'package:core/core.dart';
import 'package:feature_auth/src/data/local/auth_session_controller.dart';
import 'package:feature_auth/src/data/local/google_identity_provider.dart';
import 'package:feature_auth/src/data/models/auth_requests.dart';
import 'package:feature_auth/src/data/models/login_request.dart';
import 'package:feature_auth/src/data/remote/auth_api.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:network/network.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(
    this._api,
    this._tokenStore,
    this._sessionController,
    this._googleIdentity,
  );

  final AuthApi _api;
  final TokenStore _tokenStore;
  final AuthSessionController _sessionController;
  final GoogleIdentityProvider _googleIdentity;

  @override
  Future<Result<AuthSession?>> restoreSession() async {
    final token = await _tokenStore.read();
    if (token == null || token.isEmpty) {
      await _sessionController.clearSession();
      return const Ok(null);
    }
    return guard(() async {
      final response = await _api.getMe();
      final session = AuthSession(
        accessToken: token,
        user: response.data.toEntity(),
      );
      _sessionController.setSession(session);
      return session;
    });
  }

  @override
  Future<Result<void>> heartbeat() => guard(() => _api.heartbeat());

  @override
  Future<Result<AuthSession>> login({
    required String username,
    required String password,
    String? turnstileToken,
  }) => guard(() async {
    final response = await _api.login(
      LoginRequest(
        username: username,
        password: password,
        turnstileToken: turnstileToken,
      ),
    );
    final session = response.data.toEntity();
    await _tokenStore.write(session.accessToken);
    _sessionController.setSession(session);
    return session;
  });

  @override
  Future<Result<GoogleAuthOutcome>> loginWithGoogle() async {
    final String? idToken;
    try {
      idToken = await _googleIdentity.obtainIdToken();
    } on GoogleSignInCancelledException {
      return const Err(ServerFailure('Đã huỷ đăng nhập Google'));
    } on StateError catch (e) {
      return Err(ServerFailure(e.message));
    } catch (_) {
      return const Err(ServerFailure('Không thể kết nối Google Sign-In'));
    }

    if (idToken == null || idToken.isEmpty) {
      return const Err(ServerFailure('Không nhận được Google ID Token hợp lệ'));
    }

    return guard(() async {
      final response = await _api.loginWithGoogle(
        GoogleAuthRequest(idToken: idToken!),
      );
      final outcome = response.data.toEntity();
      if (!outcome.requiresVerification && outcome.session != null) {
        await _tokenStore.write(outcome.session!.accessToken);
        _sessionController.setSession(outcome.session);
      }
      return outcome;
    });
  }

  @override
  Future<Result<AuthUser>> register({
    required String userName,
    required String email,
    required String password,
    required String firstName,
    String? lastName,
    String? phone,
    String? turnstileToken,
  }) => guard(() async {
    final response = await _api.register(
      RegisterRequest(
        userName: userName,
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        turnstileToken: turnstileToken,
      ),
    );
    return response.data.toEntity();
  });

  @override
  Future<Result<bool>> checkVerificationStatus(String email) => guard(() async {
    final response = await _api.checkVerificationStatus(email);
    return response.data.verified;
  });

  @override
  Future<Result<void>> verifyEmailDirect(String token) =>
      guard(() => _api.verifyEmailDirect(VerifyEmailRequest(token: token)));

  @override
  Future<Result<void>> resendVerification({
    required String contactInfo,
    String? turnstileToken,
  }) => guard(
    () => _api.resendVerification(
      ContactInfoRequest(
        contactInfo: contactInfo,
        turnstileToken: turnstileToken,
      ),
    ),
  );

  @override
  Future<Result<void>> initiateForgotPassword({
    required String contactInfo,
    String? turnstileToken,
  }) => guard(
    () => _api.initiateForgotPassword(
      ContactInfoRequest(
        contactInfo: contactInfo,
        turnstileToken: turnstileToken,
      ),
    ),
  );

  @override
  Future<Result<ResetTokenStatus>> verifyResetToken(String token) =>
      guard(() async {
        final response = await _api.verifyResetToken(token);
        return response.data.toEntity();
      });

  @override
  Future<Result<void>> completeForgotPassword({
    required String resetToken,
    required String newPassword,
    required String confirmNewPassword,
  }) => guard(
    () => _api.completeForgotPassword(
      CompleteForgotPasswordRequest(
        resetToken: resetToken,
        newPassword: newPassword,
        confirmNewPassword: confirmNewPassword,
      ),
    ),
  );

  @override
  Future<void> logout() async {
    await guard(() => _api.logout());
    await _tokenStore.clear();
    await _sessionController.clearSession();
    try {
      await _googleIdentity.signOut();
    } catch (_) {
      // Ignore Google sign-out errors during local logout
    }
  }
}
