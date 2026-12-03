import 'package:json_annotation/json_annotation.dart';

part 'login_request.g.dart';

@JsonSerializable(createFactory: false, includeIfNull: false)
class LoginRequest {
  const LoginRequest({
    required this.username,
    required this.password,
    this.turnstileToken,
  });

  final String username;
  final String password;
  final String? turnstileToken;

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}
