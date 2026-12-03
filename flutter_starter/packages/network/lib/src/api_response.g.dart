// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResponse<T> _$ApiResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => $checkedCreate('ApiResponse', json, ($checkedConvert) {
  final val = ApiResponse<T>(
    data: $checkedConvert('data', (v) => fromJsonT(v)),
    success: $checkedConvert('success', (v) => v as bool? ?? true),
    message: $checkedConvert('message', (v) => v as String?),
    statusCode: $checkedConvert('statusCode', (v) => (v as num?)?.toInt()),
    errors: $checkedConvert(
      'errors',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)),
    ),
  );
  return val;
});
