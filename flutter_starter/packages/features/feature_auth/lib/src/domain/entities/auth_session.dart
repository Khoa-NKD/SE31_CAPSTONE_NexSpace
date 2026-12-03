import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_session.freezed.dart';

enum AuthUserRole { user, organizer, admin, unknown }

enum AuthUserStatus { active, inactive, locked, deleted, unknown }

enum AuthUserGender { male, female, other, unknown }

@freezed
abstract class AuthUser with _$AuthUser {
  const factory AuthUser({
    required int id,
    required String userName,
    required String email,
    String? firstName,
    String? lastName,
    String? fullName,
    String? phone,
    AuthUserGender? gender,
    String? birthDate,
    String? avatar,
    required AuthUserRole role,
    required AuthUserStatus status,
    required bool verified,
    @Default(false) bool twoFactorEnabled,
  }) = _AuthUser;
}

@freezed
abstract class AuthSession with _$AuthSession {
  const factory AuthSession({
    required String accessToken,
    required AuthUser user,
    DateTime? expiresAt,
  }) = _AuthSession;
}

@freezed
abstract class GoogleAuthOutcome with _$GoogleAuthOutcome {
  const factory GoogleAuthOutcome({
    required bool requiresVerification,
    required String email,
    required String message,
    AuthSession? session,
  }) = _GoogleAuthOutcome;
}

@freezed
abstract class ResetTokenStatus with _$ResetTokenStatus {
  const factory ResetTokenStatus({
    required bool valid,
    required String message,
    String? email,
  }) = _ResetTokenStatus;
}
