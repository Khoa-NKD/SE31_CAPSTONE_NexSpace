import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BookingAddonsSelector extends StatelessWidget {
  const BookingAddonsSelector({
    super.key,
    required this.addons,
    required this.selectedIds,
    required this.onToggle,
  });

  final List<BookingAddonOption> addons;
  final List<int> selectedIds;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    if (addons.isEmpty) return const SizedBox.shrink();
    final money = NumberFormat('#,##0', 'vi_VN');
    final paidAddons = addons
        .where((a) => !a.isComplimentary && (a.addonPricePerHour ?? 0) > 0)
        .toList();
    final freeAddons = addons.where((a) => a.isComplimentary).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tiện ích & Dịch vụ thêm',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (freeAddons.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: freeAddons
                    .map((a) => Chip(label: Text('${a.name} (Miễn phí)')))
                    .toList(),
              ),
            ],
            if (paidAddons.isNotEmpty) ...[
              const SizedBox(height: 10),
              ...paidAddons.map(
                (addon) => CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: selectedIds.contains(addon.amenityId),
                  title: Text(addon.name),
                  subtitle: Text(
                    '+${money.format(addon.addonPricePerHour ?? 0)}đ/giờ',
                  ),
                  onChanged: (_) => onToggle(addon.amenityId),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
