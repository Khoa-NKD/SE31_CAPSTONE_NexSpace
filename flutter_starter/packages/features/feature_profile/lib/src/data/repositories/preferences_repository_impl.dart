import 'package:core/core.dart';
import 'package:feature_profile/src/data/models/preference_models.dart';
import 'package:feature_profile/src/data/remote/preferences_api.dart';
import 'package:feature_profile/src/domain/entities/customer_preferences.dart';
import 'package:feature_profile/src/domain/repositories/preferences_repository.dart';
import 'package:network/network.dart';

class PreferencesRepositoryImpl implements PreferencesRepository {
  const PreferencesRepositoryImpl(this._api);

  final PreferencesApi _api;

  @override
  Future<Result<CustomerPreferences>> getMyPreferences() => guard(() async {
    final response = await _api.getMyPreferences();
    return response.data.toEntity();
  });

  @override
  Future<Result<CustomerPreferences>> savePreferences({
    required List<String> districts,
    required List<int> amenityIds,
    double? budgetMin,
    double? budgetMax,
    required ResourceCategoryPreference resourceCategory,
    NoiseLevelPreference? noiseLevel,
    BookingPurposePreference? purpose,
  }) => guard(() async {
    final response = await _api.updateMyPreferences(
      UpdateCustomerPreferenceRequest(
        districts: districts
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList(),
        amenityIds: amenityIds,
        budgetMin: budgetMin,
        budgetMax: budgetMax,
        resourceCategory: switch (resourceCategory) {
          ResourceCategoryPreference.desk => 'DESK',
          ResourceCategoryPreference.room => 'ROOM',
          ResourceCategoryPreference.any => 'ANY',
        },
        noiseLevel: switch (noiseLevel) {
          NoiseLevelPreference.quiet => 'QUIET',
          NoiseLevelPreference.moderate => 'MODERATE',
          NoiseLevelPreference.lively => 'LIVELY',
          null => null,
        },
        purpose: switch (purpose) {
          BookingPurposePreference.study => 'STUDY',
          BookingPurposePreference.freelance => 'FREELANCE',
          BookingPurposePreference.teamWork => 'TEAM_WORK',
          BookingPurposePreference.meeting => 'MEETING',
          BookingPurposePreference.event => 'EVENT',
          BookingPurposePreference.other => 'OTHER',
          null => null,
        },
      ),
    );
    return response.data.toEntity();
  });

  @override
  Future<Result<void>> deleteMyPreferences() =>
      guard(() => _api.deleteMyPreferences());
}
