import 'package:core/module.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/domain/utils/payment_format_helper.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class PaymentTransactionCard extends StatelessWidget {
  const PaymentTransactionCard({
    super.key,
    required this.tx,
    required this.isDownloading,
    required this.onDownloadPdf,
  });

  final PaymentTransaction tx;
  final bool isDownloading;
  final VoidCallback onDownloadPdf;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final money = NumberFormat('#,##0', 'vi_VN');
    final bId = tx.bookingId;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('GD #${tx.orderCode}', style: theme.textTheme.titleSmall),
                const Spacer(),
                Chip(label: Text(paymentStatusLabel(tx.status))),
              ],
            ),
            if (tx.workspaceName != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(tx.workspaceName!),
              ),
            Text(
              '${money.format(tx.amount)} ${tx.currency} • ${reconciliationStatusLabel(tx.reconciliationStatus)}',
              style: theme.textTheme.bodySmall,
            ),
            if (tx.bookingCode != null)
              Text(
                'Đơn đặt chỗ: #${tx.bookingCode}',
                style: theme.textTheme.bodySmall,
              ),
            if (tx.paidAt ?? tx.createdAt case final dt?)
              Text('Thời gian: $dt', style: theme.textTheme.bodySmall),
            if (tx.failureReason != null && tx.failureReason!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  tx.failureReason!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                if (bId != null && tx.status == PaymentStatus.pending)
                  FilledButton.tonal(
                    onPressed: () => context.push(
                      AppRoutes.paymentCheckoutOf(
                        bId,
                        bookingCode: tx.bookingCode,
                      ),
                    ),
                    child: const Text('Thanh toán ngay'),
                  ),
                if (bId != null && tx.status == PaymentStatus.success) ...[
                  FilledButton.tonal(
                    onPressed: () => context.push(
                      AppRoutes.paymentReceiptOf(
                        bId,
                        bookingCode: tx.bookingCode,
                      ),
                    ),
                    child: const Text('Hoá đơn VAT'),
                  ),
                  OutlinedButton(
                    onPressed: isDownloading ? null : onDownloadPdf,
                    child: const Text('Tải PDF'),
                  ),
                ],
                if (bId != null)
                  TextButton(
                    onPressed: () => context.push(
                      AppRoutes.bookingConfirmationOf(
                        bookingId: bId,
                        bookingCode: tx.bookingCode,
                      ),
                    ),
                    child: const Text('Chi tiết đơn'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
