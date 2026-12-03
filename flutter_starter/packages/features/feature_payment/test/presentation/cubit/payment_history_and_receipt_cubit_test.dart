import 'package:core/core.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/domain/repositories/payment_repository.dart';
import 'package:feature_payment/src/presentation/cubit/invoice_receipt_cubit.dart';
import 'package:feature_payment/src/presentation/cubit/payment_history_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockPaymentRepository extends Mock implements PaymentRepository {}

void main() {
  late _MockPaymentRepository repo;

  setUp(() {
    repo = _MockPaymentRepository();
  });

  test('PaymentHistoryCubit loads page 1 then appends page 2', () async {
    when(
      () => repo.getPaymentHistory(status: null, page: 1, size: 12),
    ).thenAnswer(
      (_) async => const Ok(
        PaymentTransactionPage(
          items: [
            PaymentTransaction(
              id: 1,
              orderCode: 1001,
              bookingId: 10,
              amount: 120000,
              status: PaymentStatus.success,
            ),
          ],
          page: 1,
          totalElements: 2,
          hasNext: true,
        ),
      ),
    );
    when(
      () => repo.getPaymentHistory(status: null, page: 2, size: 12),
    ).thenAnswer(
      (_) async => const Ok(
        PaymentTransactionPage(
          items: [
            PaymentTransaction(
              id: 2,
              orderCode: 1002,
              bookingId: 11,
              amount: 150000,
              status: PaymentStatus.pending,
            ),
          ],
          page: 2,
          totalElements: 2,
          hasNext: false,
        ),
      ),
    );

    final cubit = PaymentHistoryCubit(repo);
    await cubit.load();
    expect(cubit.state.items.length, 1);
    expect(cubit.state.hasNext, true);

    await cubit.loadMore();
    expect(cubit.state.items.length, 2);
    expect(cubit.state.hasNext, false);

    await cubit.close();
  });

  test('InvoiceReceiptCubit loads invoice detail cleanly', () async {
    when(() => repo.getInvoice(22)).thenAnswer(
      (_) async => const Ok(
        InvoiceDetail(
          bookingId: 22,
          bookingCode: 'BK-22',
          orderCode: 55522,
          invoiceNumber: 'INV-2026-0022',
          invoiceUrl: 'https://cdn.example.com/inv22.pdf',
          totalAmount: 300000,
          status: 'ISSUED',
        ),
      ),
    );

    final cubit = InvoiceReceiptCubit(repo);
    await cubit.load(22);

    expect(cubit.state.isLoading, false);
    expect(cubit.state.invoice?.invoiceNumber, 'INV-2026-0022');
    expect(
      cubit.state.invoice?.invoiceUrl,
      'https://cdn.example.com/inv22.pdf',
    );

    await cubit.close();
  });
}
