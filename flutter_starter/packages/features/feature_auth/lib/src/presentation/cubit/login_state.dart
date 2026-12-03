import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

enum LoginStatus { initial, loading, success, requiresVerification, failure }

@freezed
abstract class LoginState with _$LoginState {
  const LoginState._();

  const factory LoginState({
    @Default(LoginStatus.initial) LoginStatus status,
    @Default('') String username,
    @Default('') String password,
    AuthSession? session,
    String? pendingVerificationEmail,
    String? errorMessage,
  }) = _LoginState;

  bool get canSubmit =>
      username.trim().isNotEmpty &&
      password.isNotEmpty &&
      status != LoginStatus.loading;
}
