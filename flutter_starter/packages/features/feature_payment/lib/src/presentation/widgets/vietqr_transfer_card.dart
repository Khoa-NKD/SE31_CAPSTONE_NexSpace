import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/domain/utils/payment_format_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:ui_kit/ui_kit.dart';

class VietQrTransferCard extends StatelessWidget {
  const VietQrTransferCard({
    super.key,
    required this.checkout,
    required this.remainingSeconds,
    required this.isExpired,
    this.exchangeRate,
  });

  final PaymentCheckout checkout;
  final int remainingSeconds;
  final bool isExpired;
  final ExchangeRateQuote? exchangeRate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final money = NumberFormat('#,##0', 'vi_VN');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _CheckoutHeaderStrip(
              orderRef: checkout.bookingCode ?? '#${checkout.orderCode}',
              remainingSeconds: remainingSeconds,
              isExpired: isExpired,
            ),
            const SizedBox(height: 12),
            Text(
              '${money.format(checkout.amount)} ${checkout.currency}',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (exchangeRate != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  'Tỷ giá tham chiếu: 1 ${exchangeRate!.baseCurrency} ≈ ${money.format(exchangeRate!.exchangeRate)} ${exchangeRate!.targetCurrency}',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: 14),
            _QrBox(qrData: checkout.qrCode, isExpired: isExpired),
            const SizedBox(height: 14),
            if (!isExpired) ...[
              _CopyFieldTile(
                label: 'Ngân hàng',
                value: checkout.bankName ?? 'MBBank',
              ),
              _CopyFieldTile(
                label: 'Số tài khoản',
                value: checkout.accountNumber ?? '--',
                canCopy: (checkout.accountNumber ?? '').isNotEmpty,
              ),
              _CopyFieldTile(
                label: 'Chủ tài khoản',
                value: checkout.accountName ?? 'NEXSPACE',
              ),
              _CopyFieldTile(
                label: 'Số tiền (VNĐ)',
                value: '${checkout.amount.round()}',
                displayValue: '${money.format(checkout.amount)}đ',
                canCopy: true,
              ),
              _CopyFieldTile(
                label: 'Nội dung CK',
                value: checkout.description ?? '',
                canCopy: (checkout.description ?? '').isNotEmpty,
                highlight: true,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CheckoutHeaderStrip extends StatelessWidget {
  const _CheckoutHeaderStrip({
    required this.orderRef,
    required this.remainingSeconds,
    required this.isExpired,
  });

  final String orderRef;
  final int remainingSeconds;
  final bool isExpired;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Chip(label: Text('PayOS • $orderRef')),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: isExpired
                ? colors.errorContainer
                : colors.secondaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            isExpired
                ? 'Hết hạn'
                : 'Còn ${formatPaymentMmSs(remainingSeconds)}',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: isExpired
                  ? colors.onErrorContainer
                  : colors.onSecondaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _QrBox extends StatelessWidget {
  const _QrBox({required this.qrData, required this.isExpired});

  final String qrData;
  final bool isExpired;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    if (isExpired) {
      return Container(
        height: 196,
        width: 196,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.errorContainer.withAlpha(80),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.timer_off_outlined, size: 36, color: colors.error),
            const SizedBox(height: 8),
            const Text('Mã VietQR đã hết hạn'),
          ],
        ),
      );
    }
    if (qrData.isEmpty) {
      return const SizedBox(
        height: 196,
        child: Center(child: Text('Không có dữ liệu QR khả dụng')),
      );
    }
    return QrCodeView(data: qrData, size: 196);
  }
}

class _CopyFieldTile extends StatelessWidget {
  const _CopyFieldTile({
    required this.label,
    required this.value,
    this.displayValue,
    this.canCopy = false,
    this.highlight = false,
  });

  final String label;
  final String value;
  final String? displayValue;
  final bool canCopy;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 108,
            child: Text(label, style: theme.textTheme.bodySmall),
          ),
          Expanded(
            child: Text(
              displayValue ?? value,
              textAlign: TextAlign.right,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: highlight ? FontWeight.bold : FontWeight.w500,
                color: highlight ? theme.colorScheme.primary : null,
              ),
            ),
          ),
          if (canCopy)
            IconButton(
              icon: const Icon(Icons.copy, size: 16),
              tooltip: 'Sao chép',
              onPressed: () {
                Clipboard.setData(ClipboardData(text: value));
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Đã sao chép: $value')));
              },
            ),
        ],
      ),
    );
  }
}
