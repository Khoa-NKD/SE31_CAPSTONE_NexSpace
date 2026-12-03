import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:feature_payment/src/data/models/payment_enums.dart';
import 'package:feature_payment/src/data/remote/payment_api.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/domain/repositories/payment_repository.dart';
import 'package:network/network.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  const PaymentRepositoryImpl(this._api, this._dio);

  final PaymentApi _api;
  final Dio _dio;

  @override
  Future<Result<PaymentCheckout>> createPaymentCheckout(int bookingId) =>
      guard(() async {
        final res = await _api.createPaymentCheckout(bookingId);
        return res.data.toEntity();
      });

  @override
  Future<Result<PaymentStatusSnapshot>> getPaymentStatus(int bookingId) =>
      guard(() async {
        final res = await _api.getPaymentStatus(bookingId);
        return res.data.toEntity();
      });

  @override
  Future<Result<void>> cancelPayment(
    int orderCode, {
    String reason = 'Khách hàng hủy giữ chỗ',
  }) => guard(() => _api.cancelPayment(orderCode, reason));

  @override
  Future<Result<ExchangeRateQuote>> getExchangeRate() => guard(() async {
    final res = await _api.getExchangeRate();
    return res.data.toEntity();
  });

  @override
  Future<Result<PaymentTransactionPage>> getPaymentHistory({
    PaymentStatus? status,
    int page = 1,
    int size = 12,
  }) => guard(() async {
    final res = await _api.getPaymentHistory(
      status: status != null ? paymentStatusToQuery(status) : null,
      page: page,
      size: size,
    );
    final raw = res.data;
    final currentPage = raw.currentPage;
    return PaymentTransactionPage(
      items: raw.items.map((e) => e.toEntity()).toList(),
      page: currentPage,
      totalElements: raw.total,
      hasNext: raw.hasNext || (currentPage < raw.totalPages),
    );
  });

  @override
  Future<Result<InvoiceDetail>> getInvoice(int bookingId) => guard(() async {
    final res = await _api.getInvoice(bookingId);
    return res.data.toEntity();
  });

  @override
  Future<Result<Uint8List>> downloadInvoicePdfBytes(int bookingId) async {
    final res = await guard(() async {
      final response = await _dio.get<List<int>>(
        '/api/v1/customer/bookings/$bookingId/receipt/download',
        options: Options(responseType: ResponseType.bytes),
      );
      return response.data ?? const <int>[];
    });
    return switch (res) {
      Ok(:final value) when value.isEmpty => const Err(
        ServerFailure('File hóa đơn PDF rỗng.'),
      ),
      Ok(:final value) => Ok(Uint8List.fromList(value)),
      Err(:final failure) => Err(failure),
    };
  }
}
