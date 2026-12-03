import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:feature_profile/src/domain/entities/customer_profile.dart';
import 'package:feature_profile/src/domain/repositories/profile_repository.dart';
import 'package:feature_profile/src/domain/validators/profile_validators.dart';
import 'package:feature_profile/src/presentation/cubit/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repository) : super(const ProfileState());

  final ProfileRepository _repository;

  Future<void> loadProfile() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await _repository.getProfile();
    if (isClosed) return;
    switch (result) {
      case Ok(value: final profile):
        emit(state.copyWith(isLoading: false, profile: profile));
      case Err(failure: final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<bool> updateProfile({
    required String firstName,
    String? lastName,
    String? phone,
    String? birthDate,
    ProfileGender? gender,
    String? avatar,
  }) async {
    final validationError =
        ProfileValidators.validateFirstName(firstName) ??
        ProfileValidators.validateLastNameOptional(lastName ?? '') ??
        ProfileValidators.validatePhoneOptional(phone ?? '') ??
        ProfileValidators.validateAvatarUrlOptional(avatar ?? '');
    if (validationError != null) {
      emit(state.copyWith(errorMessage: validationError, successMessage: null));
      return false;
    }

    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );
    final result = await _repository.updateProfile(
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      birthDate: birthDate,
      gender: gender,
      avatar: avatar,
    );
    if (isClosed) return false;
    switch (result) {
      case Ok(value: final profile):
        emit(
          state.copyWith(
            isSaving: false,
            profile: profile,
            successMessage: 'Cập nhật hồ sơ thành công',
          ),
        );
        return true;
      case Err(failure: final failure):
        emit(state.copyWith(isSaving: false, errorMessage: failure.message));
        return false;
    }
  }

  Future<void> uploadAvatar({
    required Uint8List bytes,
    required String fileName,
  }) async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );
    final result = await _repository.uploadAvatarBytes(
      bytes: bytes,
      fileName: fileName,
    );
    if (isClosed) return;
    switch (result) {
      case Ok(value: final profile):
        emit(
          state.copyWith(
            isSaving: false,
            profile: profile,
            successMessage: 'Đã cập nhật ảnh đại diện',
          ),
        );
      case Err(failure: final failure):
        emit(state.copyWith(isSaving: false, errorMessage: failure.message));
    }
  }

  Future<void> updateAvatarUrl(String url) async {
    final validationError = ProfileValidators.validateAvatarUrlOptional(url);
    if (url.trim().isEmpty || validationError != null) {
      emit(
        state.copyWith(
          errorMessage: validationError ?? 'Vui lòng nhập đường dẫn ảnh hợp lệ',
          successMessage: null,
        ),
      );
      return;
    }
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );
    final result = await _repository.updateAvatarUrl(url);
    if (isClosed) return;
    switch (result) {
      case Ok(value: final profile):
        emit(
          state.copyWith(
            isSaving: false,
            profile: profile,
            successMessage: 'Đã cập nhật ảnh đại diện',
          ),
        );
      case Err(failure: final failure):
        emit(state.copyWith(isSaving: false, errorMessage: failure.message));
    }
  }

  Future<void> deleteAvatar() async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );
    final result = await _repository.deleteAvatar();
    if (isClosed) return;
    switch (result) {
      case Ok(value: final profile):
        emit(
          state.copyWith(
            isSaving: false,
            profile: profile,
            successMessage: 'Đã gỡ ảnh đại diện',
          ),
        );
      case Err(failure: final failure):
        emit(state.copyWith(isSaving: false, errorMessage: failure.message));
    }
  }

  Future<bool> deleteAccount({required String password, String? reason}) async {
    if (password.isEmpty) {
      emit(state.copyWith(errorMessage: 'Vui lòng nhập mật khẩu để xác nhận'));
      return false;
    }
    emit(state.copyWith(isDeletingAccount: true, errorMessage: null));
    final result = await _repository.deleteAccount(
      password: password,
      reason: reason,
    );
    if (isClosed) return false;
    switch (result) {
      case Ok():
        emit(state.copyWith(isDeletingAccount: false, accountDeleted: true));
        return true;
      case Err(failure: final failure):
        emit(
          state.copyWith(
            isDeletingAccount: false,
            errorMessage: failure.message,
          ),
        );
        return false;
    }
  }

  void clearMessages() {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }
}
