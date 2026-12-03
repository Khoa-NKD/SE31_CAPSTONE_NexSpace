// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UserModel', json, ($checkedConvert) {
      final val = UserModel(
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
            _$ApiUserGenderEnumMap,
            v,
            unknownValue: ApiUserGender.unknown,
          ),
        ),
        birthDate: $checkedConvert('birthDate', (v) => v as String?),
        avatar: $checkedConvert('avatar', (v) => v as String?),
        role: $checkedConvert(
          'role',
          (v) =>
              $enumDecodeNullable(
                _$ApiUserRoleEnumMap,
                v,
                unknownValue: ApiUserRole.unknown,
              ) ??
              ApiUserRole.user,
        ),
        status: $checkedConvert(
          'status',
          (v) =>
              $enumDecodeNullable(
                _$ApiUserStatusEnumMap,
                v,
                unknownValue: ApiUserStatus.unknown,
              ) ??
              ApiUserStatus.active,
        ),
        verified: $checkedConvert('verified', (v) => v as bool? ?? false),
        twoFactorEnabled: $checkedConvert(
          'twoFactorEnabled',
          (v) => v as bool? ?? false,
        ),
      );
      return val;
    });

const _$ApiUserGenderEnumMap = {
  ApiUserGender.male: 'MALE',
  ApiUserGender.female: 'FEMALE',
  ApiUserGender.other: 'OTHER',
  ApiUserGender.unknown: 'unknown',
};

const _$ApiUserRoleEnumMap = {
  ApiUserRole.user: 'USER',
  ApiUserRole.organizer: 'ORGANIZER',
  ApiUserRole.admin: 'ADMIN',
  ApiUserRole.unknown: 'unknown',
};

const _$ApiUserStatusEnumMap = {
  ApiUserStatus.active: 'ACTIVE',
  ApiUserStatus.inactive: 'INACTIVE',
  ApiUserStatus.locked: 'LOCKED',
  ApiUserStatus.deleted: 'DELETED',
  ApiUserStatus.unknown: 'unknown',
};
