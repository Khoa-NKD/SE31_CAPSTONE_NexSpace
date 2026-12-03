import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:feature_payment/src/data/models/payment_enums.dart';
import 'package:feature_payment/src/data/models/payment_models.dart';
import 'package:feature_payment/src/data/remote/payment_api.dart';
import 'package:feature_payment/src/data/repositories/payment_repository_impl.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/domain/repositories/payment_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockPaymentApi extends Mock implements PaymentApi {}

class _MockDio extends Mock implements Dio {}

void main() {
  late _MockPaymentApi api;
  late _MockDio dio;
  late PaymentRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(Options());
  });

  setUp(() {
    api = _MockPaymentApi();
    dio = _MockDio();
    repository = PaymentRepositoryImpl(api, dio);
  });

  test('createPaymentCheckout maps PayOS VietQR response cleanly', () async {
    when(() => api.createPaymentCheckout(42)).thenAnswer(
      (_) async => const ApiResponse(
        data: PaymentCheckoutModel(
          orderCode: 987654,
          bookingId: 42,
          bookingCode: 'BK-42',
          amount: 150000,
          currency: 'VND',
          qrCode: '000201010212',
          bankName: 'MBBank',
          accountNumber: '0987654321',
          description: 'NX42 7654',
          checkoutUrl: 'https://pay.payos.vn/web/abc',
        ),
      ),
    );

    final res = await repository.createPaymentCheckout(42);
    expect(res, isA<Ok<PaymentCheckout>>());
    final checkout = (res as Ok<PaymentCheckout>).value;
    expect(checkout.orderCode, 987654);
    expect(checkout.qrCode, '000201010212');
    expect(checkout.checkoutUrl, 'https://pay.payos.vn/web/abc');
  });

  test('getPaymentHistory maps paged transactions cleanly', () async {
    when(
      () => api.getPaymentHistory(status: 'SUCCESS', page: 1, size: 12),
    ).thenAnswer(
      (_) async => const ApiResponse(
        data: PagedResponse(
          content: [
            PaymentTransactionModel(
              id: 7,
              orderCode: 123456,
              bookingId: 42,
              bookingCode: 'BK-42',
              workspaceName: 'NexSpace D1',
              amount: 200000,
              status: ApiPaymentStatus.success,
              reconciliationStatus: ApiReconciliationStatus.matched,
            ),
          ],
          page: 1,
          size: 12,
          totalElements: 1,
          totalPages: 1,
        ),
      ),
    );

    final res = await repository.getPaymentHistory(
      status: PaymentStatus.success,
    );
    expect(res, isA<Ok<PaymentTransactionPage>>());
    final page = (res as Ok<PaymentTransactionPage>).value;
    expect(page.items.single.status, PaymentStatus.success);
    expect(
      page.items.single.reconciliationStatus,
      ReconciliationStatus.matched,
    );
  });

  test(
    'downloadInvoicePdfBytes returns bytes and rejects empty payload',
    () async {
      when(
        () => dio.get<List<int>>(
          '/api/v1/customer/bookings/42/receipt/download',
          options: any(named: 'options'),
        ),
      ).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(),
          data: <int>[37, 80, 68, 70],
          statusCode: 200,
        ),
      );

      final okRes = await repository.downloadInvoicePdfBytes(42);
      expect(okRes, isA<Ok<Uint8List>>());
      expect((okRes as Ok<Uint8List>).value, [37, 80, 68, 70]);

      when(
        () => dio.get<List<int>>(
          '/api/v1/customer/bookings/42/receipt/download',
          options: any(named: 'options'),
        ),
      ).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(),
          data: <int>[],
          statusCode: 200,
        ),
      );

      final emptyRes = await repository.downloadInvoicePdfBytes(42);
      expect(emptyRes, isA<Err<Uint8List>>());
    },
  );
}
