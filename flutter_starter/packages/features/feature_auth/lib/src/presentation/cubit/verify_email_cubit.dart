import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/verify_email_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VerifyEmailCubit extends Cubit<VerifyEmailState> {
  VerifyEmailCubit(this._repository) : super(const VerifyEmailState());

  final AuthRepository _repository;
  Timer? _pollTimer;
  Timer? _cooldownTimer;

  void start(String email) {
    emit(
      state.copyWith(email: email.trim(), status: VerifyEmailStatus.waiting),
    );
    _startCooldown();
    _pollTimer?.cancel();
    if (email.trim().isEmpty) return;

    _pollTimer = Timer.periodic(const Duration(seconds: 2), (_) async {
      final result = await _repository.checkVerificationStatus(state.email);
      if (isClosed) return;
      if (result case Ok(:final value) when value) {
        _stopTimers();
        emit(
          state.copyWith(
            status: VerifyEmailStatus.verified,
            infoMessage: 'Xác thực email thành công!',
            errorMessage: null,
          ),
        );
      }
    });
  }

  Future<void> verifyWithToken(String token) async {
    final trimmed = token.trim();
    if (trimmed.isEmpty) return;
    emit(
      state.copyWith(
        status: VerifyEmailStatus.verifyingToken,
        errorMessage: null,
      ),
    );
    final result = await _repository.verifyEmailDirect(trimmed);
    if (isClosed) return;

    switch (result) {
      case Ok():
        _stopTimers();
        emit(
          state.copyWith(
            status: VerifyEmailStatus.verified,
            infoMessage: 'Xác thực email thành công!',
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            status: VerifyEmailStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }

  Future<void> resend({String? turnstileToken}) async {
    if (state.resendCooldownSeconds > 0 || state.email.isEmpty) return;
    emit(
      state.copyWith(
        status: VerifyEmailStatus.resending,
        errorMessage: null,
        infoMessage: null,
      ),
    );
    final result = await _repository.resendVerification(
      contactInfo: state.email,
      turnstileToken: turnstileToken,
    );
    if (isClosed) return;

    switch (result) {
      case Ok():
        _startCooldown();
        emit(
          state.copyWith(
            status: VerifyEmailStatus.waiting,
            infoMessage:
                'Đã gửi lại email xác thực. Vui lòng kiểm tra hộp thư.',
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            status: VerifyEmailStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }

  void _startCooldown() {
    _cooldownTimer?.cancel();
    emit(state.copyWith(resendCooldownSeconds: 60));
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }
      final next = state.resendCooldownSeconds - 1;
      emit(state.copyWith(resendCooldownSeconds: next < 0 ? 0 : next));
      if (next <= 0) timer.cancel();
    });
  }

  void _stopTimers() {
    _pollTimer?.cancel();
    _cooldownTimer?.cancel();
  }

  @override
  Future<void> close() async {
    _stopTimers();
    return super.close();
  }
}
