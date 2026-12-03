import 'package:feature_profile/src/domain/entities/customer_preferences.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'preferences_state.freezed.dart';

@freezed
abstract class PreferencesState with _$PreferencesState {
  const factory PreferencesState({
    CustomerPreferences? loaded,
    @Default(<String>[]) List<String> selectedDistricts,
    @Default(<int>[]) List<int> amenityIds,
    double? budgetMin,
    double? budgetMax,
    @Default(ResourceCategoryPreference.any)
    ResourceCategoryPreference resourceCategory,
    NoiseLevelPreference? noiseLevel,
    BookingPurposePreference? purpose,
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    String? successMessage,
    String? errorMessage,
  }) = _PreferencesState;
}
