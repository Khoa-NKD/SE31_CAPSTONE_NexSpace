import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_checkout_state.freezed.dart';

@freezed
abstract class PaymentCheckoutState with _$PaymentCheckoutState {
  const factory PaymentCheckoutState({
    required int bookingId,
    String? bookingCode,
    String? seatCode,
    PaymentCheckout? checkout,
    PaymentStatusSnapshot? statusSnapshot,
    ExchangeRateQuote? exchangeRate,
    @Default(true) bool isLoading,
    @Default(false) bool isCancelling,
    @Default(false) bool isDownloadingInvoice,
    @Default(false) bool isCancelledByUser,
    @Default(false) bool isExpired,
    @Default(600) int remainingSeconds,
    String? savedInvoicePath,
    String? infoMessage,
    String? errorMessage,
  }) = _PaymentCheckoutState;

  const PaymentCheckoutState._();

  bool get isConfirmed => statusSnapshot?.isConfirmed ?? false;

  bool get hasTerminated =>
      !isConfirmed &&
      (isExpired ||
          remainingSeconds <= 0 ||
          (statusSnapshot?.isTerminated ?? false));
}
