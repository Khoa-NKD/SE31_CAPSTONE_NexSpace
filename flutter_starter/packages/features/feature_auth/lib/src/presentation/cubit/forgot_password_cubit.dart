import 'package:core/core.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/domain/validators/auth_validators.dart';
import 'package:feature_auth/src/presentation/cubit/forgot_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._repository) : super(const ForgotPasswordState());

  final AuthRepository _repository;

  void initWithToken(String? token) {
    if (token == null || token.trim().isEmpty) return;
    emit(state.copyWith(resetToken: token.trim()));
    verifyTokenPressed();
  }

  void contactChanged(String v) =>
      emit(state.copyWith(contactInfo: v, errorMessage: null));
  void tokenChanged(String v) =>
      emit(state.copyWith(resetToken: v, errorMessage: null));
  void newPasswordChanged(String v) =>
      emit(state.copyWith(newPassword: v, errorMessage: null));
  void confirmPasswordChanged(String v) =>
      emit(state.copyWith(confirmPassword: v, errorMessage: null));

  Future<void> initiatePressed({String? turnstileToken}) async {
    if (state.contactInfo.trim().isEmpty) {
      emit(
        state.copyWith(
          status: ForgotPasswordStatus.failure,
          errorMessage: 'Vui lòng nhập email hoặc tên đăng nhập',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        status: ForgotPasswordStatus.loading,
        errorMessage: null,
        infoMessage: null,
      ),
    );
    final result = await _repository.initiateForgotPassword(
      contactInfo: state.contactInfo.trim(),
      turnstileToken: turnstileToken,
    );
    if (isClosed) return;

    switch (result) {
      case Ok():
        emit(
          state.copyWith(
            step: ForgotPasswordStep.enterToken,
            status: ForgotPasswordStatus.ready,
            infoMessage: 'Nếu tài khoản tồn tại, email hướng dẫn đã được gửi.',
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            status: ForgotPasswordStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }

  Future<void> verifyTokenPressed() async {
    final token = state.resetToken.trim();
    if (token.isEmpty) {
      emit(
        state.copyWith(
          status: ForgotPasswordStatus.failure,
          errorMessage: 'Vui lòng nhập mã token đặt lại mật khẩu',
        ),
      );
      return;
    }
    emit(
      state.copyWith(status: ForgotPasswordStatus.loading, errorMessage: null),
    );
    final result = await _repository.verifyResetToken(token);
    if (isClosed) return;

    switch (result) {
      case Ok(:final value) when value.valid:
        emit(
          state.copyWith(
            step: ForgotPasswordStep.resetPassword,
            status: ForgotPasswordStatus.ready,
            infoMessage: value.message.isNotEmpty ? value.message : null,
          ),
        );
      case Ok(:final value):
        emit(
          state.copyWith(
            status: ForgotPasswordStatus.failure,
            errorMessage: value.message.isNotEmpty
                ? value.message
                : 'Token không hợp lệ hoặc đã hết hạn',
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            status: ForgotPasswordStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }

  Future<void> completePressed() async {
    final pwdErr = AuthValidators.validatePassword(state.newPassword);
    if (pwdErr != null) {
      emit(
        state.copyWith(
          status: ForgotPasswordStatus.failure,
          errorMessage: pwdErr,
        ),
      );
      return;
    }
    if (state.newPassword != state.confirmPassword) {
      emit(
        state.copyWith(
          status: ForgotPasswordStatus.failure,
          errorMessage: 'Mật khẩu xác nhận không khớp',
        ),
      );
      return;
    }
    emit(
      state.copyWith(status: ForgotPasswordStatus.loading, errorMessage: null),
    );
    final result = await _repository.completeForgotPassword(
      resetToken: state.resetToken.trim(),
      newPassword: state.newPassword,
      confirmNewPassword: state.confirmPassword,
    );
    if (isClosed) return;

    switch (result) {
      case Ok():
        emit(
          state.copyWith(
            step: ForgotPasswordStep.completed,
            status: ForgotPasswordStatus.ready,
            infoMessage: 'Đặt lại mật khẩu thành công. Hãy đăng nhập lại.',
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            status: ForgotPasswordStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }
}
