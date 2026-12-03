import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BookingPriceSummaryCard extends StatelessWidget {
  const BookingPriceSummaryCard({
    super.key,
    required this.priceCalculation,
    this.fallbackBooking,
  });

  final PriceCalculation? priceCalculation;
  final BookingRecord? fallbackBooking;

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat('#,##0', 'vi_VN');
    final calc = priceCalculation;
    final rec = fallbackBooking;
    if (calc == null && rec == null) return const SizedBox.shrink();

    final baseAmount = calc?.baseAmount ?? rec?.baseAmount ?? 0;
    final surchargeAmount = calc?.surchargeAmount ?? rec?.surchargeAmount ?? 0;
    final addonAmount = calc?.addonAmount ?? rec?.addonAmount ?? 0;
    final taxAmount = calc?.taxAmount ?? rec?.taxAmount ?? 0;
    final serviceFee = calc?.serviceFeeAmount ?? rec?.serviceFeeAmount ?? 0;
    final discount = calc?.discountAmount ?? rec?.discountAmount ?? 0;
    final finalPrice = calc?.finalPrice ?? rec?.finalPrice ?? 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Chi tiết chi phí',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 10),
            _PriceRow('Giá cơ bản', '${money.format(baseAmount)}đ'),
            if (surchargeAmount > 0)
              _PriceRow('Phụ phí', '${money.format(surchargeAmount)}đ'),
            if (addonAmount > 0)
              _PriceRow('Tiện ích thêm', '${money.format(addonAmount)}đ'),
            if (taxAmount > 0)
              _PriceRow('Thuế VAT', '${money.format(taxAmount)}đ'),
            if (serviceFee > 0)
              _PriceRow('Phí dịch vụ', '${money.format(serviceFee)}đ'),
            if (discount > 0)
              _PriceRow('Giảm giá', '-${money.format(discount)}đ'),
            const Divider(height: 20),
            _PriceRow(
              'Tổng thanh toán',
              '${money.format(finalPrice)}đ',
              isTotal: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow(this.label, this.value, {this.isTotal = false});

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final style = isTotal
        ? Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
          )
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Text(label, style: style),
          const Spacer(),
          Text(value, style: style),
        ],
      ),
    );
  }
}
