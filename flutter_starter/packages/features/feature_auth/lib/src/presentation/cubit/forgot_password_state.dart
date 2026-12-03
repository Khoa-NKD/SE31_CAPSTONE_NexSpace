import 'package:freezed_annotation/freezed_annotation.dart';

part 'forgot_password_state.freezed.dart';

enum ForgotPasswordStep { enterContact, enterToken, resetPassword, completed }

enum ForgotPasswordStatus { initial, loading, ready, failure }

@freezed
abstract class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState({
    @Default(ForgotPasswordStep.enterContact) ForgotPasswordStep step,
    @Default(ForgotPasswordStatus.initial) ForgotPasswordStatus status,
    @Default('') String contactInfo,
    @Default('') String resetToken,
    @Default('') String newPassword,
    @Default('') String confirmPassword,
    String? infoMessage,
    String? errorMessage,
  }) = _ForgotPasswordState;
}
