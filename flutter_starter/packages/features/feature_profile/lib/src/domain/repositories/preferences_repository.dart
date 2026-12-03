import 'package:core/core.dart';
import 'package:feature_profile/src/domain/entities/customer_preferences.dart';

abstract interface class PreferencesRepository {
  Future<Result<CustomerPreferences>> getMyPreferences();

  Future<Result<CustomerPreferences>> savePreferences({
    required List<String> districts,
    required List<int> amenityIds,
    double? budgetMin,
    double? budgetMax,
    required ResourceCategoryPreference resourceCategory,
    NoiseLevelPreference? noiseLevel,
    BookingPurposePreference? purpose,
  });

  Future<Result<void>> deleteMyPreferences();
}
