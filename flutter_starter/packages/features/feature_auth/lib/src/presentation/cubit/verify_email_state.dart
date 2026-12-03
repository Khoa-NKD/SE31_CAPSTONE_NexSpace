import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_email_state.freezed.dart';

enum VerifyEmailStatus { waiting, resending, verifyingToken, verified, failure }

@freezed
abstract class VerifyEmailState with _$VerifyEmailState {
  const factory VerifyEmailState({
    @Default(VerifyEmailStatus.waiting) VerifyEmailStatus status,
    @Default('') String email,
    @Default(60) int resendCooldownSeconds,
    String? infoMessage,
    String? errorMessage,
  }) = _VerifyEmailState;
}
