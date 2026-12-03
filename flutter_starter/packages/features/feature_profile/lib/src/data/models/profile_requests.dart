import 'package:json_annotation/json_annotation.dart';

part 'profile_requests.g.dart';

@JsonSerializable(createFactory: false, includeIfNull: false)
class UpdateProfileRequest {
  const UpdateProfileRequest({
    required this.firstName,
    this.lastName,
    this.phone,
    this.birthDate,
    this.gender,
    this.avatar,
  });

  final String firstName;
  final String? lastName;
  final String? phone;
  final String? birthDate;
  final String? gender;
  final String? avatar;

  Map<String, dynamic> toJson() => _$UpdateProfileRequestToJson(this);
}

@JsonSerializable(createFactory: false)
class UpdateAvatarRequest {
  const UpdateAvatarRequest({required this.avatarUrl});

  final String avatarUrl;

  Map<String, dynamic> toJson() => _$UpdateAvatarRequestToJson(this);
}

@JsonSerializable(createFactory: false)
class ChangePasswordRequest {
  const ChangePasswordRequest({
    required this.oldPassword,
    required this.newPassword,
    required this.confirmNewPassword,
  });

  final String oldPassword;
  final String newPassword;
  final String confirmNewPassword;

  Map<String, dynamic> toJson() => _$ChangePasswordRequestToJson(this);
}

@JsonSerializable(createFactory: false, includeIfNull: false)
class DeleteAccountRequest {
  const DeleteAccountRequest({required this.password, this.reason});

  final String password;
  final String? reason;

  Map<String, dynamic> toJson() => _$DeleteAccountRequestToJson(this);
}
