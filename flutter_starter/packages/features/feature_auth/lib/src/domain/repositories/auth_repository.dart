import 'package:core/core.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';

abstract interface class AuthRepository {
  Future<Result<AuthSession?>> restoreSession();

  Future<Result<void>> heartbeat();

  Future<Result<AuthSession>> login({
    required String username,
    required String password,
    String? turnstileToken,
  });

  Future<Result<GoogleAuthOutcome>> loginWithGoogle();

  Future<Result<AuthUser>> register({
    required String userName,
    required String email,
    required String password,
    required String firstName,
    String? lastName,
    String? phone,
    String? turnstileToken,
  });

  Future<Result<bool>> checkVerificationStatus(String email);

  Future<Result<void>> verifyEmailDirect(String token);

  Future<Result<void>> resendVerification({
    required String contactInfo,
    String? turnstileToken,
  });

  Future<Result<void>> initiateForgotPassword({
    required String contactInfo,
    String? turnstileToken,
  });

  Future<Result<ResetTokenStatus>> verifyResetToken(String token);

  Future<Result<void>> completeForgotPassword({
    required String resetToken,
    required String newPassword,
    required String confirmNewPassword,
  });

  Future<void> logout();
}
