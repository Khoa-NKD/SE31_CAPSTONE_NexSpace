import 'package:feature_auth/src/data/models/user_model.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_responses.g.dart';

@JsonSerializable(createToJson: false)
class GoogleAuthResponseModel {
  const GoogleAuthResponseModel({
    this.requiresVerification = false,
    this.email = '',
    this.message = '',
    this.accessToken,
    this.expiresAt,
    this.user,
  });

  factory GoogleAuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GoogleAuthResponseModelFromJson(json);

  final bool requiresVerification;
  final String email;
  final String message;
  final String? accessToken;
  final DateTime? expiresAt;
  final UserModel? user;

  GoogleAuthOutcome toEntity() => GoogleAuthOutcome(
    requiresVerification: requiresVerification,
    email: email,
    message: message,
    session: accessToken != null && user != null
        ? AuthSession(
            accessToken: accessToken!,
            user: user!.toEntity(),
            expiresAt: expiresAt,
          )
        : null,
  );
}

@JsonSerializable(createToJson: false)
class VerificationStatusModel {
  const VerificationStatusModel({this.verified = false});

  factory VerificationStatusModel.fromJson(Map<String, dynamic> json) =>
      _$VerificationStatusModelFromJson(json);

  final bool verified;
}

@JsonSerializable(createToJson: false)
class TokenValidationModel {
  const TokenValidationModel({
    this.valid = false,
    this.message = '',
    this.email,
  });

  factory TokenValidationModel.fromJson(Map<String, dynamic> json) =>
      _$TokenValidationModelFromJson(json);

  final bool valid;
  final String message;
  final String? email;

  ResetTokenStatus toEntity() =>
      ResetTokenStatus(valid: valid, message: message, email: email);
}
