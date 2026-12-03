import 'package:core/core.dart';
import 'package:feature_profile/src/data/models/preference_models.dart';
import 'package:feature_profile/src/data/remote/preferences_api.dart';
import 'package:feature_profile/src/data/repositories/preferences_repository_impl.dart';
import 'package:feature_profile/src/domain/entities/customer_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockPreferencesApi extends Mock implements PreferencesApi {}

void main() {
  late _MockPreferencesApi api;
  late PreferencesRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(
      const UpdateCustomerPreferenceRequest(
        districts: [],
        amenityIds: [],
        resourceCategory: 'ANY',
      ),
    );
  });

  setUp(() {
    api = _MockPreferencesApi();
    repository = PreferencesRepositoryImpl(api);
  });

  test('getMyPreferences maps BE enums accurately', () async {
    final model = CustomerPreferenceModel.fromJson({
      'customerId': 5,
      'districts': ['Hải Châu', 'Sơn Trà'],
      'amenityIds': [1, 2],
      'budgetMin': 50000,
      'budgetMax': 200000,
      'resourceCategory': 'DESK',
      'noiseLevel': 'QUIET',
      'purpose': 'FREELANCE',
    });
    when(
      () => api.getMyPreferences(),
    ).thenAnswer((_) async => ApiResponse(data: model));

    final result = await repository.getMyPreferences();

    expect(
      result,
      isA<Ok<CustomerPreferences>>()
          .having((r) => r.value.districts, 'districts', [
            'Hải Châu',
            'Sơn Trà',
          ])
          .having(
            (r) => r.value.resourceCategory,
            'category',
            ResourceCategoryPreference.desk,
          )
          .having(
            (r) => r.value.noiseLevel,
            'noise',
            NoiseLevelPreference.quiet,
          )
          .having(
            (r) => r.value.purpose,
            'purpose',
            BookingPurposePreference.freelance,
          ),
    );
  });
}
