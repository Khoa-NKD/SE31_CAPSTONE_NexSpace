// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoogleAuthResponseModel _$GoogleAuthResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GoogleAuthResponseModel', json, ($checkedConvert) {
  final val = GoogleAuthResponseModel(
    requiresVerification: $checkedConvert(
      'requiresVerification',
      (v) => v as bool? ?? false,
    ),
    email: $checkedConvert('email', (v) => v as String? ?? ''),
    message: $checkedConvert('message', (v) => v as String? ?? ''),
    accessToken: $checkedConvert('accessToken', (v) => v as String?),
    expiresAt: $checkedConvert(
      'expiresAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    user: $checkedConvert(
      'user',
      (v) => v == null ? null : UserModel.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

VerificationStatusModel _$VerificationStatusModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VerificationStatusModel', json, ($checkedConvert) {
  final val = VerificationStatusModel(
    verified: $checkedConvert('verified', (v) => v as bool? ?? false),
  );
  return val;
});

TokenValidationModel _$TokenValidationModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('TokenValidationModel', json, ($checkedConvert) {
  final val = TokenValidationModel(
    valid: $checkedConvert('valid', (v) => v as bool? ?? false),
    message: $checkedConvert('message', (v) => v as String? ?? ''),
    email: $checkedConvert('email', (v) => v as String?),
  );
  return val;
});
