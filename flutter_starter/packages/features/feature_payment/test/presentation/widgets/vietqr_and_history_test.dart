import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/presentation/widgets/payment_transaction_card.dart';
import 'package:feature_payment/src/presentation/widgets/vietqr_transfer_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  testWidgets('VietQrTransferCard renders QR code and bank fields', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: VietQrTransferCard(
              checkout: PaymentCheckout(
                orderCode: 12345,
                bookingId: 9,
                bookingCode: 'BK-9',
                amount: 180000,
                qrCode: '000201010212NEXSPACE',
                bankName: 'MBBank',
                accountNumber: '0987654321',
                accountName: 'NEXSPACE',
                description: 'NX9 2345',
              ),
              remainingSeconds: 540,
              isExpired: false,
              exchangeRate: ExchangeRateQuote(exchangeRate: 25450),
            ),
          ),
        ),
      ),
    );

    expect(find.byType(QrCodeView), findsOneWidget);
    expect(find.text('MBBank'), findsOneWidget);
    expect(find.text('0987654321'), findsOneWidget);
    expect(find.text('NX9 2345'), findsOneWidget);
    expect(find.text('Còn 09:00'), findsOneWidget);
  });

  testWidgets('PaymentTransactionCard shows pending and success actions', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              PaymentTransactionCard(
                tx: const PaymentTransaction(
                  id: 1,
                  orderCode: 111,
                  bookingId: 10,
                  bookingCode: 'BK-10',
                  amount: 100000,
                  status: PaymentStatus.pending,
                ),
                isDownloading: false,
                onDownloadPdf: () {},
              ),
              PaymentTransactionCard(
                tx: const PaymentTransaction(
                  id: 2,
                  orderCode: 222,
                  bookingId: 11,
                  bookingCode: 'BK-11',
                  amount: 200000,
                  status: PaymentStatus.success,
                ),
                isDownloading: false,
                onDownloadPdf: () {},
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Thanh toán ngay'), findsOneWidget);
    expect(find.text('Hoá đơn VAT'), findsOneWidget);
    expect(find.text('Tải PDF'), findsOneWidget);
  });
}
