import 'package:json_annotation/json_annotation.dart';

part 'auth_requests.g.dart';

@JsonSerializable(createFactory: false, includeIfNull: false)
class RegisterRequest {
  const RegisterRequest({
    required this.userName,
    required this.email,
    required this.password,
    required this.firstName,
    this.lastName,
    this.phone,
    this.turnstileToken,
  });

  final String userName;
  final String email;
  final String password;
  final String firstName;
  final String? lastName;
  final String? phone;
  final String? turnstileToken;

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}

@JsonSerializable(createFactory: false)
class GoogleAuthRequest {
  const GoogleAuthRequest({required this.idToken});

  final String idToken;

  Map<String, dynamic> toJson() => _$GoogleAuthRequestToJson(this);
}

@JsonSerializable(createFactory: false, includeIfNull: false)
class ContactInfoRequest {
  const ContactInfoRequest({required this.contactInfo, this.turnstileToken});

  final String contactInfo;
  final String? turnstileToken;

  Map<String, dynamic> toJson() => _$ContactInfoRequestToJson(this);
}

@JsonSerializable(createFactory: false)
class VerifyEmailRequest {
  const VerifyEmailRequest({required this.token});

  final String token;

  Map<String, dynamic> toJson() => _$VerifyEmailRequestToJson(this);
}

@JsonSerializable(createFactory: false)
class CompleteForgotPasswordRequest {
  const CompleteForgotPasswordRequest({
    required this.resetToken,
    required this.newPassword,
    required this.confirmNewPassword,
  });

  final String resetToken;
  final String newPassword;
  final String confirmNewPassword;

  Map<String, dynamic> toJson() => _$CompleteForgotPasswordRequestToJson(this);
}
