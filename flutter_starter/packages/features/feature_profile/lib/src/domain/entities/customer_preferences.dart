import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_preferences.freezed.dart';

enum ResourceCategoryPreference { desk, room, any }

enum NoiseLevelPreference { quiet, moderate, lively }

enum BookingPurposePreference {
  study,
  freelance,
  teamWork,
  meeting,
  event,
  other,
}

@freezed
abstract class CustomerPreferences with _$CustomerPreferences {
  const CustomerPreferences._();

  const factory CustomerPreferences({
    int? customerId,
    @Default(<String>[]) List<String> districts,
    @Default(<int>[]) List<int> amenityIds,
    double? budgetMin,
    double? budgetMax,
    @Default(ResourceCategoryPreference.any)
    ResourceCategoryPreference resourceCategory,
    NoiseLevelPreference? noiseLevel,
    BookingPurposePreference? purpose,
    String? updatedAt,
  }) = _CustomerPreferences;

  bool get hasConfiguredPreferences =>
      districts.isNotEmpty ||
      amenityIds.isNotEmpty ||
      budgetMin != null ||
      budgetMax != null ||
      resourceCategory != ResourceCategoryPreference.any ||
      noiseLevel != null ||
      purpose != null;
}
