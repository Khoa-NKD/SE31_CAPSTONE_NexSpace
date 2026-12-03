import 'package:core/module.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentConfirmedCard extends StatelessWidget {
  const PaymentConfirmedCard({
    super.key,
    required this.bookingId,
    this.bookingCode,
    required this.isDownloading,
    required this.onDownloadPdf,
  });

  final int bookingId;
  final String? bookingCode;
  final bool isDownloading;
  final VoidCallback onDownloadPdf;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: colors.primaryContainer,
              child: Icon(Icons.check_circle, size: 40, color: colors.primary),
            ),
            const SizedBox(height: 16),
            Text(
              'Thanh toán đã được xác nhận!',
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Đơn ${bookingCode != null ? '#$bookingCode' : '#$bookingId'} đã giữ chỗ chính thức.',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => context.go(
                  AppRoutes.bookingConfirmationOf(
                    bookingId: bookingId,
                    bookingCode: bookingCode,
                  ),
                ),
                icon: const Icon(Icons.qr_code_2),
                label: const Text('Xem Thẻ Check-in & Chi tiết'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: isDownloading ? null : onDownloadPdf,
                icon: isDownloading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.picture_as_pdf_outlined),
                label: Text(
                  isDownloading ? 'Đang tải hoá đơn...' : 'Tải Hoá Đơn (PDF)',
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.push(
                AppRoutes.paymentReceiptOf(bookingId, bookingCode: bookingCode),
              ),
              child: const Text('Xem chi tiết hoá đơn điện tử'),
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentExpiredCard extends StatelessWidget {
  const PaymentExpiredCard({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.warning_amber_rounded,
              size: 40,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(
              'Phiên thanh toán đã hết hạn',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            const Text(
              'Vui lòng không chuyển khoản cho mã QR cũ. Bạn có thể kiểm tra lại danh sách đơn đặt chỗ hoặc tạo lại phiên mới.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => context.go(AppRoutes.myBookings),
                    child: const Text('Đơn của tôi'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: onRetry,
                    child: const Text('Tạo lại QR'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
