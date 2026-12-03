// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$UpdateProfileRequestToJson(
  UpdateProfileRequest instance,
) => <String, dynamic>{
  'firstName': instance.firstName,
  'lastName': ?instance.lastName,
  'phone': ?instance.phone,
  'birthDate': ?instance.birthDate,
  'gender': ?instance.gender,
  'avatar': ?instance.avatar,
};

Map<String, dynamic> _$UpdateAvatarRequestToJson(
  UpdateAvatarRequest instance,
) => <String, dynamic>{'avatarUrl': instance.avatarUrl};

Map<String, dynamic> _$ChangePasswordRequestToJson(
  ChangePasswordRequest instance,
) => <String, dynamic>{
  'oldPassword': instance.oldPassword,
  'newPassword': instance.newPassword,
  'confirmNewPassword': instance.confirmNewPassword,
};

Map<String, dynamic> _$DeleteAccountRequestToJson(
  DeleteAccountRequest instance,
) => <String, dynamic>{
  'password': instance.password,
  'reason': ?instance.reason,
};
