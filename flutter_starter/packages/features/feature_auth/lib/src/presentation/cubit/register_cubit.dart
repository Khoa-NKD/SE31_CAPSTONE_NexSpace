import 'package:core/core.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/domain/validators/auth_validators.dart';
import 'package:feature_auth/src/presentation/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._repository) : super(const RegisterState());

  final AuthRepository _repository;

  void userNameChanged(String v) =>
      emit(state.copyWith(userName: v, errorMessage: null));
  void emailChanged(String v) =>
      emit(state.copyWith(email: v, errorMessage: null));
  void passwordChanged(String v) =>
      emit(state.copyWith(password: v, errorMessage: null));
  void firstNameChanged(String v) =>
      emit(state.copyWith(firstName: v, errorMessage: null));
  void lastNameChanged(String v) =>
      emit(state.copyWith(lastName: v, errorMessage: null));
  void phoneChanged(String v) =>
      emit(state.copyWith(phone: v, errorMessage: null));

  Future<void> submitted({String? turnstileToken}) async {
    if (state.isSubmitting) return;
    final errors = _validate();
    if (errors.isNotEmpty) {
      emit(
        state.copyWith(
          status: RegisterStatus.failure,
          fieldErrors: errors,
          errorMessage: errors.values.first,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: RegisterStatus.loading,
        fieldErrors: const {},
        errorMessage: null,
      ),
    );

    final phone = state.phone.trim();
    final lastName = state.lastName.trim();
    final result = await _repository.register(
      userName: state.userName.trim(),
      email: state.email.trim(),
      password: state.password,
      firstName: state.firstName.trim(),
      lastName: lastName.isEmpty ? null : lastName,
      phone: phone.isEmpty ? null : phone,
      turnstileToken: turnstileToken,
    );
    if (isClosed) return;

    switch (result) {
      case Ok(:final value):
        emit(
          state.copyWith(
            status: RegisterStatus.success,
            createdUser: value,
            errorMessage: null,
          ),
        );
      case Err(:final failure):
        final serverErrors = failure is ServerFailure
            ? failure.fieldErrors
            : const <String, String>{};
        emit(
          state.copyWith(
            status: RegisterStatus.failure,
            fieldErrors: serverErrors,
            errorMessage: failure.message,
          ),
        );
    }
  }

  Map<String, String> _validate() {
    final errors = <String, String>{};
    final u = AuthValidators.validateUsername(state.userName);
    if (u != null) errors['userName'] = u;
    final e = AuthValidators.validateEmail(state.email);
    if (e != null) errors['email'] = e;
    final p = AuthValidators.validatePassword(state.password);
    if (p != null) errors['password'] = p;
    final f = AuthValidators.validateFirstName(state.firstName);
    if (f != null) errors['firstName'] = f;
    final ph = AuthValidators.validatePhoneOptional(state.phone);
    if (ph != null) errors['phone'] = ph;
    return errors;
  }
}
