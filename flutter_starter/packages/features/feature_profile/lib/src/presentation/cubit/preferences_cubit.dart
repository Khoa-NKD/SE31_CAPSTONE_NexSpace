import 'package:core/core.dart';
import 'package:feature_profile/src/domain/entities/customer_preferences.dart';
import 'package:feature_profile/src/domain/repositories/preferences_repository.dart';
import 'package:feature_profile/src/domain/validators/profile_validators.dart';
import 'package:feature_profile/src/presentation/cubit/preferences_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PreferencesCubit extends Cubit<PreferencesState> {
  PreferencesCubit(this._repository) : super(const PreferencesState());

  final PreferencesRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await _repository.getMyPreferences();
    if (isClosed) return;
    switch (result) {
      case Ok(value: final prefs):
        emit(_applyLoaded(state.copyWith(isLoading: false), prefs));
      case Err(failure: final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  void toggleDistrict(String district) {
    final current = List<String>.from(state.selectedDistricts);
    if (current.contains(district)) {
      current.remove(district);
    } else if (current.length < 5) {
      current.add(district);
    } else {
      emit(state.copyWith(errorMessage: 'Chọn tối đa 5 quận/khu vực'));
      return;
    }
    emit(
      state.copyWith(
        selectedDistricts: current,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void setResourceCategory(ResourceCategoryPreference category) {
    emit(
      state.copyWith(
        resourceCategory: category,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void setNoiseLevel(NoiseLevelPreference? noiseLevel) {
    emit(
      state.copyWith(
        noiseLevel: noiseLevel,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void setPurpose(BookingPurposePreference? purpose) {
    emit(
      state.copyWith(
        purpose: purpose,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  void setBudget({double? min, double? max}) {
    emit(
      state.copyWith(
        budgetMin: min,
        budgetMax: max,
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  Future<void> save() async {
    final validationError = ProfileValidators.validatePreferences(
      districts: state.selectedDistricts,
      resourceCategory: state.resourceCategory,
      budgetMin: state.budgetMin,
      budgetMax: state.budgetMax,
    );
    if (validationError != null) {
      emit(state.copyWith(errorMessage: validationError, successMessage: null));
      return;
    }

    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );
    final result = await _repository.savePreferences(
      districts: state.selectedDistricts,
      amenityIds: state.amenityIds,
      budgetMin: state.budgetMin,
      budgetMax: state.budgetMax,
      resourceCategory: state.resourceCategory,
      noiseLevel: state.noiseLevel,
      purpose: state.purpose,
    );
    if (isClosed) return;
    switch (result) {
      case Ok(value: final prefs):
        emit(
          _applyLoaded(
            state.copyWith(isSaving: false),
            prefs,
          ).copyWith(successMessage: 'Đã lưu sở thích không gian làm việc'),
        );
      case Err(failure: final failure):
        emit(state.copyWith(isSaving: false, errorMessage: failure.message));
    }
  }

  Future<void> resetPreferences() async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );
    final result = await _repository.deleteMyPreferences();
    if (isClosed) return;
    switch (result) {
      case Ok():
        emit(
          const PreferencesState(
            successMessage: 'Đã đặt lại sở thích không gian',
          ),
        );
      case Err(failure: final failure):
        emit(state.copyWith(isSaving: false, errorMessage: failure.message));
    }
  }

  PreferencesState _applyLoaded(
    PreferencesState base,
    CustomerPreferences prefs,
  ) => base.copyWith(
    loaded: prefs,
    selectedDistricts: prefs.districts,
    amenityIds: prefs.amenityIds,
    budgetMin: prefs.budgetMin,
    budgetMax: prefs.budgetMax,
    resourceCategory: prefs.resourceCategory,
    noiseLevel: prefs.noiseLevel,
    purpose: prefs.purpose,
  );
}
