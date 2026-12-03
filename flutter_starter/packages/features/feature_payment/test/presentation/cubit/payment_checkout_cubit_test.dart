import 'package:core/core.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/domain/repositories/payment_repository.dart';
import 'package:feature_payment/src/presentation/cubit/payment_checkout_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockPaymentRepository extends Mock implements PaymentRepository {}

void main() {
  late _MockPaymentRepository repo;

  setUp(() {
    repo = _MockPaymentRepository();
  });

  test(
    'initialize loads checkout, rate, and updates status on confirm',
    () async {
      final futureExp = DateTime.now()
          .add(const Duration(minutes: 9))
          .toIso8601String();
      when(() => repo.createPaymentCheckout(10)).thenAnswer(
        (_) async => Ok(
          PaymentCheckout(
            orderCode: 888999,
            bookingId: 10,
            bookingCode: 'BK-10',
            amount: 250000,
            qrCode: '000201VIETQR',
            expiresAt: futureExp,
          ),
        ),
      );
      when(() => repo.getExchangeRate()).thenAnswer(
        (_) async => const Ok(ExchangeRateQuote(exchangeRate: 25450)),
      );
      var statusCalls = 0;
      when(() => repo.getPaymentStatus(10)).thenAnswer((_) async {
        statusCalls += 1;
        return Ok(
          PaymentStatusSnapshot(
            orderCode: 888999,
            bookingId: 10,
            paymentStatus: statusCalls >= 2
                ? PaymentStatus.success
                : PaymentStatus.pending,
            bookingStatus: statusCalls >= 2 ? 'CONFIRMED' : 'PENDING_PAYMENT',
          ),
        );
      });

      final cubit = PaymentCheckoutCubit(repo);
      await cubit.initialize(bookingId: 10);

      expect(cubit.state.isLoading, false);
      expect(cubit.state.checkout?.orderCode, 888999);
      expect(cubit.state.exchangeRate?.exchangeRate, 25450);
      expect(cubit.state.isConfirmed, false);

      await cubit.refreshStatus();
      expect(cubit.state.isConfirmed, true);

      await cubit.close();
    },
  );

  test('cancelCheckout invokes cancelPayment and marks cancelled', () async {
    final futureExp = DateTime.now()
        .add(const Duration(minutes: 8))
        .toIso8601String();
    when(() => repo.createPaymentCheckout(11)).thenAnswer(
      (_) async => Ok(
        PaymentCheckout(
          orderCode: 777111,
          bookingId: 11,
          amount: 100000,
          qrCode: 'QR11',
          expiresAt: futureExp,
        ),
      ),
    );
    when(
      () => repo.getExchangeRate(),
    ).thenAnswer((_) async => const Ok(ExchangeRateQuote(exchangeRate: 25450)));
    when(
      () => repo.getPaymentStatus(11),
    ).thenAnswer((_) async => const Ok(PaymentStatusSnapshot(bookingId: 11)));
    when(
      () => repo.cancelPayment(777111, reason: any(named: 'reason')),
    ).thenAnswer((_) async => const Ok(null));

    final cubit = PaymentCheckoutCubit(repo);
    await cubit.initialize(bookingId: 11);
    final ok = await cubit.cancelCheckout();

    expect(ok, true);
    expect(cubit.state.isCancelledByUser, true);
    verify(
      () => repo.cancelPayment(777111, reason: any(named: 'reason')),
    ).called(1);

    await cubit.close();
  });
}
