import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_state.freezed.dart';

enum RegisterStatus { initial, loading, success, failure }

@freezed
abstract class RegisterState with _$RegisterState {
  const RegisterState._();

  const factory RegisterState({
    @Default(RegisterStatus.initial) RegisterStatus status,
    @Default('') String userName,
    @Default('') String email,
    @Default('') String password,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String phone,
    AuthUser? createdUser,
    String? errorMessage,
    @Default({}) Map<String, String> fieldErrors,
  }) = _RegisterState;

  bool get isSubmitting => status == RegisterStatus.loading;
}
