// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileUserModel _$ProfileUserModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ProfileUserModel', json, ($checkedConvert) {
      final val = ProfileUserModel(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        userName: $checkedConvert('userName', (v) => v as String),
        email: $checkedConvert('email', (v) => v as String),
        firstName: $checkedConvert('firstName', (v) => v as String?),
        lastName: $checkedConvert('lastName', (v) => v as String?),
        fullName: $checkedConvert('fullName', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
        gender: $checkedConvert(
          'gender',
          (v) => $enumDecodeNullable(
            _$ApiProfileGenderEnumMap,
            v,
            unknownValue: ApiProfileGender.unknown,
          ),
        ),
        birthDate: $checkedConvert('birthDate', (v) => v as String?),
        avatar: $checkedConvert('avatar', (v) => v as String?),
        role: $checkedConvert(
          'role',
          (v) =>
              $enumDecodeNullable(
                _$ApiProfileRoleEnumMap,
                v,
                unknownValue: ApiProfileRole.unknown,
              ) ??
              ApiProfileRole.user,
        ),
        status: $checkedConvert(
          'status',
          (v) =>
              $enumDecodeNullable(
                _$ApiProfileStatusEnumMap,
                v,
                unknownValue: ApiProfileStatus.unknown,
              ) ??
              ApiProfileStatus.active,
        ),
        verified: $checkedConvert('verified', (v) => v as bool? ?? false),
        twoFactorEnabled: $checkedConvert(
          'twoFactorEnabled',
          (v) => v as bool? ?? false,
        ),
        createdAt: $checkedConvert('createdAt', (v) => v as String?),
      );
      return val;
    });

const _$ApiProfileGenderEnumMap = {
  ApiProfileGender.male: 'MALE',
  ApiProfileGender.female: 'FEMALE',
  ApiProfileGender.other: 'OTHER',
  ApiProfileGender.unknown: 'unknown',
};

const _$ApiProfileRoleEnumMap = {
  ApiProfileRole.user: 'USER',
  ApiProfileRole.organizer: 'ORGANIZER',
  ApiProfileRole.admin: 'ADMIN',
  ApiProfileRole.unknown: 'unknown',
};

const _$ApiProfileStatusEnumMap = {
  ApiProfileStatus.active: 'ACTIVE',
  ApiProfileStatus.inactive: 'INACTIVE',
  ApiProfileStatus.locked: 'LOCKED',
  ApiProfileStatus.deleted: 'DELETED',
  ApiProfileStatus.unknown: 'unknown',
};
