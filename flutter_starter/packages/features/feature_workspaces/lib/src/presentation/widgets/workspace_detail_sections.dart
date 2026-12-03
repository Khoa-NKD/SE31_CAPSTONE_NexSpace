import 'package:cached_network_image/cached_network_image.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/utils/operating_hours_helper.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WorkspaceMediaGallery extends StatefulWidget {
  const WorkspaceMediaGallery({super.key, required this.media});

  final List<WorkspaceMediaItem> media;

  @override
  State<WorkspaceMediaGallery> createState() => _WorkspaceMediaGalleryState();
}

class _WorkspaceMediaGalleryState extends State<WorkspaceMediaGallery> {
  int _pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.media.isEmpty) {
      return Container(
        height: 220,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: const Center(child: Icon(Icons.apartment_outlined, size: 48)),
      );
    }

    return SizedBox(
      height: 240,
      child: Stack(
        children: [
          PageView.builder(
            itemCount: widget.media.length,
            onPageChanged: (index) => setState(() => _pageIndex = index),
            itemBuilder: (context, index) => CachedNetworkImage(
              imageUrl: widget.media[index].url,
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => const Center(
                child: Icon(Icons.broken_image_outlined, size: 40),
              ),
            ),
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: Chip(
              visualDensity: VisualDensity.compact,
              label: Text('${_pageIndex + 1}/${widget.media.length}'),
            ),
          ),
        ],
      ),
    );
  }
}

class WorkspaceHolidayBanner extends StatelessWidget {
  const WorkspaceHolidayBanner({super.key, required this.closure});

  final WorkspaceHolidayClosure closure;

  @override
  Widget build(BuildContext context) {
    final names = closure.names.isEmpty
        ? 'kỳ nghỉ lễ'
        : closure.names.join(', ');
    final reopenText = closure.reopensAt != null
        ? ' Dự kiến mở cửa lại: ${closure.reopensAt}'
        : '';
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(
              Icons.event_busy_outlined,
              color: Theme.of(context).colorScheme.onErrorContainer,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Đang tạm đóng cho $names (${closure.start} – ${closure.end}).$reopenText',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WorkspaceOperatingHoursSection extends StatelessWidget {
  const WorkspaceOperatingHoursSection({
    super.key,
    required this.operatingHours,
    required this.cancellationRules,
  });

  final List<WorkspaceOperatingHour> operatingHours;
  final List<CancellationRule> cancellationRules;

  @override
  Widget build(BuildContext context) {
    final sortedHours = List<WorkspaceOperatingHour>.from(operatingHours)
      ..sort((a, b) => a.dayOfWeek.compareTo(b.dayOfWeek));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (sortedHours.isNotEmpty) ...[
          Text('Giờ hoạt động', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: sortedHours.map((h) {
                final text = h.isClosed
                    ? 'Đóng cửa'
                    : (h.is24Hours
                          ? 'Mở cửa 24/24'
                          : '${h.openTime ?? '--:--'} - ${h.closeTime ?? '--:--'}'
                                '${h.closesNextDay ? ' (+1 ngày)' : ''}');
                return ListTile(
                  dense: true,
                  title: Text(dayOfWeekLabel(h.dayOfWeek)),
                  trailing: Text(text),
                );
              }).toList(),
            ),
          ),
        ],
        if (cancellationRules.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            'Chính sách huỷ & hoàn tiền',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: cancellationRules
                  .map(
                    (rule) => ListTile(
                      dense: true,
                      leading: const Icon(Icons.policy_outlined, size: 20),
                      title: Text(
                        'Huỷ trước >= ${rule.minHoursBeforeStart.toStringAsFixed(0)} giờ',
                      ),
                      trailing: Text(
                        'Hoàn ${rule.refundPercent.toStringAsFixed(0)}%',
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ],
    );
  }
}

class WorkspaceAmenitiesSection extends StatelessWidget {
  const WorkspaceAmenitiesSection({super.key, required this.amenities});

  final List<WorkspaceAmenityItem> amenities;

  @override
  Widget build(BuildContext context) {
    if (amenities.isEmpty) return const SizedBox.shrink();
    final money = NumberFormat('#,##0', 'vi_VN');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Tiện ích đi kèm', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: amenities.map((item) {
            final suffix = item.isComplimentary
                ? 'Miễn phí'
                : '+${money.format(item.addonPricePerHour ?? 0)}đ/h';
            return Chip(label: Text('${item.name} ($suffix)'));
          }).toList(),
        ),
      ],
    );
  }
}

class WorkspaceFloorsPreviewSection extends StatelessWidget {
  const WorkspaceFloorsPreviewSection({super.key, required this.floors});

  final List<WorkspaceFloorSummary> floors;

  @override
  Widget build(BuildContext context) {
    if (floors.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sơ đồ tầng & Loại chỗ ngồi',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        ...floors.map((floor) {
          final desks = floor.resources
              .where((r) => r.category == ResourceCategoryType.desk)
              .length;
          final rooms = floor.resources
              .where((r) => r.category == ResourceCategoryType.room)
              .length;
          return Card(
            child: ListTile(
              leading: const Icon(Icons.layers_outlined),
              title: Text(floor.name),
              subtitle: Text('$desks bàn làm việc • $rooms phòng họp/riêng'),
            ),
          );
        }),
      ],
    );
  }
}
