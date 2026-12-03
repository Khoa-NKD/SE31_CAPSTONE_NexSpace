import 'package:core/core.dart';
import 'package:feature_profile/src/domain/repositories/profile_repository.dart';
import 'package:feature_profile/src/domain/validators/profile_validators.dart';
import 'package:feature_profile/src/presentation/cubit/change_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit(this._repository) : super(const ChangePasswordState());

  final ProfileRepository _repository;

  Future<void> submit({
    required String oldPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    final validationError =
        ProfileValidators.validatePassword(
          oldPassword,
          label: 'Mật khẩu hiện tại',
        ) ??
        ProfileValidators.validatePassword(
          newPassword,
          label: 'Mật khẩu mới',
        ) ??
        ProfileValidators.validateConfirmPassword(
          newPassword,
          confirmNewPassword,
        );
    if (validationError != null) {
      emit(state.copyWith(errorMessage: validationError, isSuccess: false));
      return;
    }
    if (oldPassword == newPassword) {
      emit(
        state.copyWith(
          errorMessage: 'Mật khẩu mới phải khác mật khẩu hiện tại',
          isSuccess: false,
        ),
      );
      return;
    }

    emit(
      state.copyWith(isSubmitting: true, errorMessage: null, isSuccess: false),
    );
    final result = await _repository.changePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
      confirmNewPassword: confirmNewPassword,
    );
    if (isClosed) return;
    switch (result) {
      case Ok():
        emit(state.copyWith(isSubmitting: false, isSuccess: true));
      case Err(failure: final failure):
        emit(
          state.copyWith(isSubmitting: false, errorMessage: failure.message),
        );
    }
  }
}
