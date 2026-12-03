import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

enum ApiUserRole {
  @JsonValue('USER')
  user,
  @JsonValue('ORGANIZER')
  organizer,
  @JsonValue('ADMIN')
  admin,
  unknown,
}

enum ApiUserStatus {
  @JsonValue('ACTIVE')
  active,
  @JsonValue('INACTIVE')
  inactive,
  @JsonValue('LOCKED')
  locked,
  @JsonValue('DELETED')
  deleted,
  unknown,
}

enum ApiUserGender {
  @JsonValue('MALE')
  male,
  @JsonValue('FEMALE')
  female,
  @JsonValue('OTHER')
  other,
  unknown,
}

@JsonSerializable(createToJson: false)
class UserModel {
  const UserModel({
    required this.id,
    required this.userName,
    required this.email,
    this.firstName,
    this.lastName,
    this.fullName,
    this.phone,
    this.gender,
    this.birthDate,
    this.avatar,
    this.role = ApiUserRole.user,
    this.status = ApiUserStatus.active,
    this.verified = false,
    this.twoFactorEnabled = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  final int id;
  final String userName;
  final String email;
  final String? firstName;
  final String? lastName;
  final String? fullName;
  final String? phone;

  @JsonKey(unknownEnumValue: ApiUserGender.unknown)
  final ApiUserGender? gender;

  final String? birthDate;
  final String? avatar;

  @JsonKey(unknownEnumValue: ApiUserRole.unknown)
  final ApiUserRole role;

  @JsonKey(unknownEnumValue: ApiUserStatus.unknown)
  final ApiUserStatus status;

  final bool verified;
  final bool twoFactorEnabled;

  AuthUser toEntity() => AuthUser(
    id: id,
    userName: userName,
    email: email,
    firstName: firstName,
    lastName: lastName,
    fullName: fullName,
    phone: phone,
    gender: switch (gender) {
      ApiUserGender.male => AuthUserGender.male,
      ApiUserGender.female => AuthUserGender.female,
      ApiUserGender.other => AuthUserGender.other,
      ApiUserGender.unknown || null => null,
    },
    birthDate: birthDate,
    avatar: avatar,
    role: switch (role) {
      ApiUserRole.user => AuthUserRole.user,
      ApiUserRole.organizer => AuthUserRole.organizer,
      ApiUserRole.admin => AuthUserRole.admin,
      ApiUserRole.unknown => AuthUserRole.unknown,
    },
    status: switch (status) {
      ApiUserStatus.active => AuthUserStatus.active,
      ApiUserStatus.inactive => AuthUserStatus.inactive,
      ApiUserStatus.locked => AuthUserStatus.locked,
      ApiUserStatus.deleted => AuthUserStatus.deleted,
      ApiUserStatus.unknown => AuthUserStatus.unknown,
    },
    verified: verified,
    twoFactorEnabled: twoFactorEnabled,
  );
}
