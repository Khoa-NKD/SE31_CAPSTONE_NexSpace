// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preference_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerPreferenceModel _$CustomerPreferenceModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CustomerPreferenceModel', json, ($checkedConvert) {
  final val = CustomerPreferenceModel(
    customerId: $checkedConvert('customerId', (v) => (v as num?)?.toInt()),
    districts: $checkedConvert(
      'districts',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    amenityIds: $checkedConvert(
      'amenityIds',
      (v) =>
          (v as List<dynamic>?)?.map((e) => (e as num).toInt()).toList() ??
          const [],
    ),
    budgetMin: $checkedConvert('budgetMin', (v) => (v as num?)?.toDouble()),
    budgetMax: $checkedConvert('budgetMax', (v) => (v as num?)?.toDouble()),
    resourceCategory: $checkedConvert(
      'resourceCategory',
      (v) =>
          $enumDecodeNullable(
            _$ApiResourceCategoryEnumMap,
            v,
            unknownValue: ApiResourceCategory.unknown,
          ) ??
          ApiResourceCategory.any,
    ),
    noiseLevel: $checkedConvert(
      'noiseLevel',
      (v) => $enumDecodeNullable(
        _$ApiNoiseLevelEnumMap,
        v,
        unknownValue: ApiNoiseLevel.unknown,
      ),
    ),
    purpose: $checkedConvert(
      'purpose',
      (v) => $enumDecodeNullable(
        _$ApiBookingPurposeEnumMap,
        v,
        unknownValue: ApiBookingPurpose.unknown,
      ),
    ),
    updatedAt: $checkedConvert('updatedAt', (v) => v as String?),
  );
  return val;
});

const _$ApiResourceCategoryEnumMap = {
  ApiResourceCategory.desk: 'DESK',
  ApiResourceCategory.room: 'ROOM',
  ApiResourceCategory.any: 'ANY',
  ApiResourceCategory.unknown: 'unknown',
};

const _$ApiNoiseLevelEnumMap = {
  ApiNoiseLevel.quiet: 'QUIET',
  ApiNoiseLevel.moderate: 'MODERATE',
  ApiNoiseLevel.lively: 'LIVELY',
  ApiNoiseLevel.unknown: 'unknown',
};

const _$ApiBookingPurposeEnumMap = {
  ApiBookingPurpose.study: 'STUDY',
  ApiBookingPurpose.freelance: 'FREELANCE',
  ApiBookingPurpose.teamWork: 'TEAM_WORK',
  ApiBookingPurpose.meeting: 'MEETING',
  ApiBookingPurpose.event: 'EVENT',
  ApiBookingPurpose.other: 'OTHER',
  ApiBookingPurpose.unknown: 'unknown',
};

Map<String, dynamic> _$UpdateCustomerPreferenceRequestToJson(
  UpdateCustomerPreferenceRequest instance,
) => <String, dynamic>{
  'districts': instance.districts,
  'amenityIds': instance.amenityIds,
  'budgetMin': ?instance.budgetMin,
  'budgetMax': ?instance.budgetMax,
  'resourceCategory': instance.resourceCategory,
  'noiseLevel': ?instance.noiseLevel,
  'purpose': ?instance.purpose,
};
