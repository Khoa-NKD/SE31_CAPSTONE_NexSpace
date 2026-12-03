import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';

class PaymentTransactionPage {
  const PaymentTransactionPage({
    this.items = const [],
    this.page = 1,
    this.totalElements = 0,
    this.hasNext = false,
  });

  final List<PaymentTransaction> items;
  final int page;
  final int totalElements;
  final bool hasNext;
}

abstract interface class PaymentRepository {
  Future<Result<PaymentCheckout>> createPaymentCheckout(int bookingId);

  Future<Result<PaymentStatusSnapshot>> getPaymentStatus(int bookingId);

  Future<Result<void>> cancelPayment(int orderCode, {String reason});

  Future<Result<ExchangeRateQuote>> getExchangeRate();

  Future<Result<PaymentTransactionPage>> getPaymentHistory({
    PaymentStatus? status,
    int page = 1,
    int size = 12,
  });

  Future<Result<InvoiceDetail>> getInvoice(int bookingId);

  Future<Result<Uint8List>> downloadInvoicePdfBytes(int bookingId);
}
