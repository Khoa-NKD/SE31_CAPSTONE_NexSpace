import 'package:feature_profile/src/domain/entities/customer_preferences.dart';
import 'package:json_annotation/json_annotation.dart';

part 'preference_models.g.dart';

enum ApiResourceCategory {
  @JsonValue('DESK')
  desk,
  @JsonValue('ROOM')
  room,
  @JsonValue('ANY')
  any,
  unknown,
}

enum ApiNoiseLevel {
  @JsonValue('QUIET')
  quiet,
  @JsonValue('MODERATE')
  moderate,
  @JsonValue('LIVELY')
  lively,
  unknown,
}

enum ApiBookingPurpose {
  @JsonValue('STUDY')
  study,
  @JsonValue('FREELANCE')
  freelance,
  @JsonValue('TEAM_WORK')
  teamWork,
  @JsonValue('MEETING')
  meeting,
  @JsonValue('EVENT')
  event,
  @JsonValue('OTHER')
  other,
  unknown,
}

@JsonSerializable(createToJson: false)
class CustomerPreferenceModel {
  const CustomerPreferenceModel({
    this.customerId,
    this.districts = const [],
    this.amenityIds = const [],
    this.budgetMin,
    this.budgetMax,
    this.resourceCategory = ApiResourceCategory.any,
    this.noiseLevel,
    this.purpose,
    this.updatedAt,
  });

  factory CustomerPreferenceModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerPreferenceModelFromJson(json);

  final int? customerId;
  final List<String> districts;
  final List<int> amenityIds;
  final double? budgetMin;
  final double? budgetMax;
  @JsonKey(unknownEnumValue: ApiResourceCategory.unknown)
  final ApiResourceCategory resourceCategory;
  @JsonKey(unknownEnumValue: ApiNoiseLevel.unknown)
  final ApiNoiseLevel? noiseLevel;
  @JsonKey(unknownEnumValue: ApiBookingPurpose.unknown)
  final ApiBookingPurpose? purpose;
  final String? updatedAt;

  CustomerPreferences toEntity() => CustomerPreferences(
    customerId: customerId,
    districts: districts,
    amenityIds: amenityIds,
    budgetMin: budgetMin,
    budgetMax: budgetMax,
    resourceCategory: switch (resourceCategory) {
      ApiResourceCategory.desk => ResourceCategoryPreference.desk,
      ApiResourceCategory.room => ResourceCategoryPreference.room,
      ApiResourceCategory.any ||
      ApiResourceCategory.unknown => ResourceCategoryPreference.any,
    },
    noiseLevel: switch (noiseLevel) {
      ApiNoiseLevel.quiet => NoiseLevelPreference.quiet,
      ApiNoiseLevel.moderate => NoiseLevelPreference.moderate,
      ApiNoiseLevel.lively => NoiseLevelPreference.lively,
      ApiNoiseLevel.unknown || null => null,
    },
    purpose: switch (purpose) {
      ApiBookingPurpose.study => BookingPurposePreference.study,
      ApiBookingPurpose.freelance => BookingPurposePreference.freelance,
      ApiBookingPurpose.teamWork => BookingPurposePreference.teamWork,
      ApiBookingPurpose.meeting => BookingPurposePreference.meeting,
      ApiBookingPurpose.event => BookingPurposePreference.event,
      ApiBookingPurpose.other => BookingPurposePreference.other,
      ApiBookingPurpose.unknown || null => null,
    },
    updatedAt: updatedAt,
  );
}

@JsonSerializable(createFactory: false, includeIfNull: false)
class UpdateCustomerPreferenceRequest {
  const UpdateCustomerPreferenceRequest({
    required this.districts,
    required this.amenityIds,
    this.budgetMin,
    this.budgetMax,
    required this.resourceCategory,
    this.noiseLevel,
    this.purpose,
  });

  final List<String> districts;
  final List<int> amenityIds;
  final double? budgetMin;
  final double? budgetMax;
  final String resourceCategory;
  final String? noiseLevel;
  final String? purpose;

  Map<String, dynamic> toJson() =>
      _$UpdateCustomerPreferenceRequestToJson(this);
}
