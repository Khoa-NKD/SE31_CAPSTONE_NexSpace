import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/utils/resource_status_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:ui_kit/ui_kit.dart';

class DigitalPassCard extends StatelessWidget {
  const DigitalPassCard({super.key, required this.booking});

  final BookingRecord booking;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final money = NumberFormat('#,##0', 'vi_VN');
    final qrData = (booking.qrTokenHash?.isNotEmpty == true)
        ? booking.qrTokenHash!
        : booking.bookingCode;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  'THẺ CHECK-IN ĐIỆN TỬ',
                  style: theme.textTheme.labelMedium,
                ),
                const Spacer(),
                Chip(label: Text(bookingStatusLabel(booking.status))),
              ],
            ),
            const SizedBox(height: 16),
            QrCodeView(data: qrData, size: 196),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: booking.bookingCode));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Đã sao chép mã đặt chỗ')),
                );
              },
              icon: const Icon(Icons.copy, size: 18),
              label: Text(
                booking.bookingCode,
                style: theme.textTheme.titleMedium,
              ),
            ),
            const Divider(height: 24),
            _PassInfoRow('Không gian', booking.workspaceName ?? '--'),
            _PassInfoRow(
              'Chỗ ngồi',
              '${booking.resourceName ?? '--'} (${booking.resourceCode ?? ''})',
            ),
            _PassInfoRow(
              'Khu / Tầng',
              booking.floorName ?? booking.zoneName ?? '--',
            ),
            _PassInfoRow('Bắt đầu', booking.startTime ?? '--'),
            _PassInfoRow('Kết thúc', booking.endTime ?? '--'),
            _PassInfoRow('Tổng tiền', '${money.format(booking.finalPrice)}đ'),
          ],
        ),
      ),
    );
  }
}

class _PassInfoRow extends StatelessWidget {
  const _PassInfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
