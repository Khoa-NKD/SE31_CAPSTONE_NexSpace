import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_profile/src/domain/entities/customer_preferences.dart';
import 'package:feature_profile/src/domain/repositories/preferences_repository.dart';
import 'package:feature_profile/src/presentation/cubit/preferences_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/preferences_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockPreferencesRepository extends Mock
    implements PreferencesRepository {}

void main() {
  late _MockPreferencesRepository repository;

  setUpAll(() {
    registerFallbackValue(ResourceCategoryPreference.any);
  });

  setUp(() => repository = _MockPreferencesRepository());

  blocTest<PreferencesCubit, PreferencesState>(
    'save enforces district-or-specific-category BE rule locally',
    build: () => PreferencesCubit(repository),
    act: (cubit) => cubit.save(),
    expect: () => const [
      PreferencesState(
        errorMessage: 'Chọn ít nhất 1 khu vực hoặc 1 loại không gian cụ thể',
      ),
    ],
  );

  blocTest<PreferencesCubit, PreferencesState>(
    'toggleDistrict + save persists valid preferences',
    build: () {
      const saved = CustomerPreferences(
        customerId: 1,
        districts: ['Hải Châu'],
        resourceCategory: ResourceCategoryPreference.desk,
      );
      when(
        () => repository.savePreferences(
          districts: ['Hải Châu'],
          amenityIds: const [],
          budgetMin: null,
          budgetMax: null,
          resourceCategory: ResourceCategoryPreference.desk,
          noiseLevel: null,
          purpose: null,
        ),
      ).thenAnswer((_) async => const Ok(saved));
      return PreferencesCubit(repository);
    },
    act: (cubit) async {
      cubit.toggleDistrict('Hải Châu');
      cubit.setResourceCategory(ResourceCategoryPreference.desk);
      await cubit.save();
    },
    verify: (cubit) {
      expect(cubit.state.selectedDistricts, ['Hải Châu']);
      expect(cubit.state.successMessage, 'Đã lưu sở thích không gian làm việc');
    },
  );
}
