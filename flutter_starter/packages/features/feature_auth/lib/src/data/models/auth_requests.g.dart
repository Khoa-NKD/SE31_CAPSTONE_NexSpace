// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$RegisterRequestToJson(RegisterRequest instance) =>
    <String, dynamic>{
      'userName': instance.userName,
      'email': instance.email,
      'password': instance.password,
      'firstName': instance.firstName,
      'lastName': ?instance.lastName,
      'phone': ?instance.phone,
      'turnstileToken': ?instance.turnstileToken,
    };

Map<String, dynamic> _$GoogleAuthRequestToJson(GoogleAuthRequest instance) =>
    <String, dynamic>{'idToken': instance.idToken};

Map<String, dynamic> _$ContactInfoRequestToJson(ContactInfoRequest instance) =>
    <String, dynamic>{
      'contactInfo': instance.contactInfo,
      'turnstileToken': ?instance.turnstileToken,
    };

Map<String, dynamic> _$VerifyEmailRequestToJson(VerifyEmailRequest instance) =>
    <String, dynamic>{'token': instance.token};

Map<String, dynamic> _$CompleteForgotPasswordRequestToJson(
  CompleteForgotPasswordRequest instance,
) => <String, dynamic>{
  'resetToken': instance.resetToken,
  'newPassword': instance.newPassword,
  'confirmNewPassword': instance.confirmNewPassword,
};
