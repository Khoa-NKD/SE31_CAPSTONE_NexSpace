import 'package:feature_auth/src/data/models/user_model.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_response_model.g.dart';

@JsonSerializable(createToJson: false)
class AuthResponseModel {
  const AuthResponseModel({
    required this.accessToken,
    required this.user,
    this.expiresAt,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);

  final String accessToken;
  final UserModel user;
  final DateTime? expiresAt;

  AuthSession toEntity() => AuthSession(
    accessToken: accessToken,
    user: user.toEntity(),
    expiresAt: expiresAt,
  );
}
