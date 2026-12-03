import 'package:feature_profile/src/domain/entities/customer_profile.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_user_model.g.dart';

enum ApiProfileRole {
  @JsonValue('USER')
  user,
  @JsonValue('ORGANIZER')
  organizer,
  @JsonValue('ADMIN')
  admin,
  unknown,
}

enum ApiProfileStatus {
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

enum ApiProfileGender {
  @JsonValue('MALE')
  male,
  @JsonValue('FEMALE')
  female,
  @JsonValue('OTHER')
  other,
  unknown,
}

@JsonSerializable(createToJson: false)
class ProfileUserModel {
  const ProfileUserModel({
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
    this.role = ApiProfileRole.user,
    this.status = ApiProfileStatus.active,
    this.verified = false,
    this.twoFactorEnabled = false,
    this.createdAt,
  });

  factory ProfileUserModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileUserModelFromJson(json);

  final int id;
  final String userName;
  final String email;
  final String? firstName;
  final String? lastName;
  final String? fullName;
  final String? phone;
  @JsonKey(unknownEnumValue: ApiProfileGender.unknown)
  final ApiProfileGender? gender;
  final String? birthDate;
  final String? avatar;
  @JsonKey(unknownEnumValue: ApiProfileRole.unknown)
  final ApiProfileRole role;
  @JsonKey(unknownEnumValue: ApiProfileStatus.unknown)
  final ApiProfileStatus status;
  final bool verified;
  final bool twoFactorEnabled;
  final String? createdAt;

  CustomerProfile toEntity() => CustomerProfile(
    id: id,
    userName: userName,
    email: email,
    firstName: firstName,
    lastName: lastName,
    fullName: fullName,
    phone: phone,
    gender: switch (gender) {
      ApiProfileGender.male => ProfileGender.male,
      ApiProfileGender.female => ProfileGender.female,
      ApiProfileGender.other => ProfileGender.other,
      ApiProfileGender.unknown || null => null,
    },
    birthDate: birthDate,
    avatar: avatar,
    role: switch (role) {
      ApiProfileRole.user => ProfileRole.user,
      ApiProfileRole.organizer => ProfileRole.organizer,
      ApiProfileRole.admin => ProfileRole.admin,
      ApiProfileRole.unknown => ProfileRole.unknown,
    },
    status: switch (status) {
      ApiProfileStatus.active => ProfileStatus.active,
      ApiProfileStatus.inactive => ProfileStatus.inactive,
      ApiProfileStatus.locked => ProfileStatus.locked,
      ApiProfileStatus.deleted => ProfileStatus.deleted,
      ApiProfileStatus.unknown => ProfileStatus.unknown,
    },
    verified: verified,
    twoFactorEnabled: twoFactorEnabled,
    createdAt: createdAt,
  );
}
