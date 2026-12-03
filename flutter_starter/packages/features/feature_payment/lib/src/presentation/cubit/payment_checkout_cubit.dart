import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_payment/src/data/services/invoice_file_saver.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/domain/repositories/payment_repository.dart';
import 'package:feature_payment/src/domain/utils/payment_format_helper.dart';
import 'package:feature_payment/src/presentation/cubit/payment_checkout_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentCheckoutCubit extends Cubit<PaymentCheckoutState> {
  PaymentCheckoutCubit(this._repository)
    : super(const PaymentCheckoutState(bookingId: 0));

  final PaymentRepository _repository;
  Timer? _countdownTimer;
  Timer? _pollTimer;
  DateTime? _targetExpiry;

  Future<void> initialize({
    required int bookingId,
    String? bookingCode,
    String? seatCode,
    String? serverTime,
    String? holdExpiresAt,
  }) async {
    _stopTimers();
    emit(
      PaymentCheckoutState(
        bookingId: bookingId,
        bookingCode: bookingCode,
        seatCode: seatCode,
        isLoading: true,
      ),
    );

    final results = await Future.wait([
      _repository.createPaymentCheckout(bookingId),
      _repository.getExchangeRate(),
    ]);
    if (isClosed) return;

    final checkoutRes = results[0] as Result<PaymentCheckout>;
    final rateRes = results[1] as Result<ExchangeRateQuote>;
    final quote = rateRes is Ok<ExchangeRateQuote> ? rateRes.value : null;

    switch (checkoutRes) {
      case Ok(:final value):
        final secs = computePaymentRemainingSeconds(
          expiresAt: value.expiresAt ?? holdExpiresAt,
          serverTime: serverTime,
        );
        emit(
          state.copyWith(
            isLoading: false,
            checkout: value,
            bookingCode: value.bookingCode ?? state.bookingCode,
            exchangeRate: quote,
            remainingSeconds: secs,
            isExpired: secs <= 0,
            errorMessage: null,
          ),
        );
        if (secs > 0) {
          _startTimers(secs);
        }
        await refreshStatus();
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoading: false,
            exchangeRate: quote,
            errorMessage: failure.message,
          ),
        );
    }
  }

  Future<void> refreshStatus() async {
    if (state.bookingId <= 0 || state.isConfirmed || state.isCancelledByUser) {
      return;
    }
    final res = await _repository.getPaymentStatus(state.bookingId);
    if (isClosed) return;
    if (res case Ok(:final value)) {
      final expired =
          !value.isConfirmed &&
          (value.isTerminated || state.remainingSeconds <= 0);
      if (value.isConfirmed || expired) {
        _stopTimers();
      }
      emit(
        state.copyWith(
          statusSnapshot: value,
          isExpired: expired,
          infoMessage: value.isConfirmed
              ? 'Thanh toán đã được xác nhận thành công!'
              : state.infoMessage,
        ),
      );
    }
  }

  Future<bool> cancelCheckout({
    String reason = 'Khách hàng hủy giữ chỗ',
  }) async {
    final orderCode = state.checkout?.orderCode;
    if (orderCode == null) {
      _stopTimers();
      emit(state.copyWith(isCancelledByUser: true));
      return true;
    }

    emit(state.copyWith(isCancelling: true, errorMessage: null));
    final res = await _repository.cancelPayment(orderCode, reason: reason);
    if (isClosed) return false;

    switch (res) {
      case Ok():
        _stopTimers();
        emit(
          state.copyWith(
            isCancelling: false,
            isCancelledByUser: true,
            infoMessage: 'Đã hủy phiên thanh toán và giải phóng slot giữ chỗ.',
          ),
        );
        return true;
      case Err(:final failure):
        emit(
          state.copyWith(isCancelling: false, errorMessage: failure.message),
        );
        return false;
    }
  }

  Future<String?> downloadInvoicePdf() async {
    if (state.bookingId <= 0) return null;
    emit(state.copyWith(isDownloadingInvoice: true, errorMessage: null));
    final res = await _repository.downloadInvoicePdfBytes(state.bookingId);
    if (isClosed) return null;

    switch (res) {
      case Ok(:final value):
        final path = await saveInvoicePdfBytes(
          bookingId: state.bookingId,
          bytes: value,
        );
        if (isClosed) return path;
        emit(
          state.copyWith(
            isDownloadingInvoice: false,
            savedInvoicePath: path,
            infoMessage: path != null
                ? 'Đã tải hóa đơn PDF về: $path'
                : 'Đã tải dữ liệu hóa đơn (${value.length} bytes).',
          ),
        );
        return path;
      case Err(:final failure):
        emit(
          state.copyWith(
            isDownloadingInvoice: false,
            errorMessage: failure.message,
          ),
        );
        return null;
    }
  }

  void _startTimers(int initialSeconds) {
    _stopTimers();
    _targetExpiry = DateTime.now().add(Duration(seconds: initialSeconds));
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (isClosed || _targetExpiry == null || state.isConfirmed) return;
      final remaining = _targetExpiry!.difference(DateTime.now()).inSeconds;
      if (remaining <= 0) {
        _stopTimers();
        emit(state.copyWith(remainingSeconds: 0, isExpired: true));
      } else {
        emit(state.copyWith(remainingSeconds: remaining));
      }
    });
    _pollTimer = Timer.periodic(
      const Duration(milliseconds: 2500),
      (_) => unawaited(refreshStatus()),
    );
  }

  void clearMessages() =>
      emit(state.copyWith(errorMessage: null, infoMessage: null));

  void _stopTimers() {
    _countdownTimer?.cancel();
    _countdownTimer = null;
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  @override
  Future<void> close() {
    _stopTimers();
    return super.close();
  }
}
