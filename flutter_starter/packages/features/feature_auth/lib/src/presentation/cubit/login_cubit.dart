import 'package:core/core.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repository) : super(const LoginState());

  final AuthRepository _repository;

  void usernameChanged(String value) {
    emit(state.copyWith(username: value, errorMessage: null));
  }

  void passwordChanged(String value) {
    emit(state.copyWith(password: value, errorMessage: null));
  }

  Future<void> submitted({String? turnstileToken}) async {
    if (!state.canSubmit) return;
    emit(state.copyWith(status: LoginStatus.loading, errorMessage: null));

    final result = await _repository.login(
      username: state.username.trim(),
      password: state.password,
      turnstileToken: turnstileToken,
    );
    if (isClosed) return;

    switch (result) {
      case Ok(:final value):
        emit(
          state.copyWith(
            status: LoginStatus.success,
            session: value,
            errorMessage: null,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }

  Future<void> googleSignInRequested() async {
    if (state.status == LoginStatus.loading) return;
    emit(state.copyWith(status: LoginStatus.loading, errorMessage: null));

    final result = await _repository.loginWithGoogle();
    if (isClosed) return;

    switch (result) {
      case Ok(:final value):
        if (value.requiresVerification) {
          emit(
            state.copyWith(
              status: LoginStatus.requiresVerification,
              pendingVerificationEmail: value.email,
              errorMessage: null,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            status: LoginStatus.success,
            session: value.session,
            errorMessage: null,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }
}
