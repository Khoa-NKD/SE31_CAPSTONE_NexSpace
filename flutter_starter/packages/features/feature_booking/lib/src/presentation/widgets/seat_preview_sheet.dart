import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/presentation/cubit/seats_selection_state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class SeatPreviewBottomPanel extends StatelessWidget {
  const SeatPreviewBottomPanel({
    super.key,
    required this.state,
    required this.onClear,
  });

  final SeatsSelectionState state;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final node = state.selectedResource;
    if (node == null) return const SizedBox.shrink();

    final detail = state.selectedResourceDetail;
    final price = detail?.pricePerHour ?? node.pricePerHour;
    final money = NumberFormat('#,##0', 'vi_VN');
    final priceText = price != null ? '${money.format(price)}đ/giờ' : '';
    final capacity = detail?.capacity ?? node.capacity;

    return Card(
      margin: const EdgeInsets.all(12),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${node.name} (${node.code})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: onClear,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            Text(
              [
                node.category == SeatCategory.room
                    ? 'Phòng riêng / Họp'
                    : 'Bàn làm việc',
                if (capacity != null) '$capacity người',
                ?(detail?.zoneName ?? node.zoneName),
                if (priceText.isNotEmpty) priceText,
              ].join(' • '),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (state.isLoadingDetail)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: LinearProgressIndicator(),
              ),
            const SizedBox(height: 10),
            FilledButton(
              onPressed: () {
                final target = AppRoutes.bookingReviewOf(
                  workspaceId: state.workspaceId,
                  resourceId: node.id,
                  startTime: state.startTime,
                  endTime: state.endTime,
                  priceType: state.priceType.name.toUpperCase(),
                );
                if (!getIt<SessionReader>().isAuthenticated) {
                  context.push(
                    '${AppRoutes.login}?redirect=${Uri.encodeComponent(target)}',
                  );
                  return;
                }
                context.push(target);
              },
              child: const Text('Giữ chỗ & Đặt ngay'),
            ),
          ],
        ),
      ),
    );
  }
}
