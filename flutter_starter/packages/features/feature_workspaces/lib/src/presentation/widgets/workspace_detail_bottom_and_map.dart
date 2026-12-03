import 'package:core/module.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/utils/operating_hours_helper.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_detail_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_detail_state.dart';
import 'package:feature_workspaces/src/presentation/widgets/osm_workspace_map.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_calendar_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailOverviewSection extends StatelessWidget {
  const DetailOverviewSection({super.key, required this.detail});

  final WorkspaceDetail detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isInstant =
        detail.bookingConfirmationMode == BookingConfirmationMode.instant;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            Chip(label: Text(workspaceCategoryLabel(detail.category))),
            Chip(
              label: Text(isInstant ? 'Xác nhận tự động' : 'Chờ đối tác duyệt'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(detail.name, style: theme.textTheme.headlineSmall),
        const SizedBox(height: 6),
        Text(
          detail.address ?? '${detail.district ?? ''}, ${detail.city ?? ''}',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (detail.description != null && detail.description!.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(detail.description!),
        ],
      ],
    );
  }
}

class DetailMapPreview extends StatelessWidget {
  const DetailMapPreview({super.key, required this.detail});

  final WorkspaceDetail detail;

  @override
  Widget build(BuildContext context) {
    final summary = WorkspaceSummary(
      id: detail.id,
      name: detail.name,
      latitude: detail.latitude,
      longitude: detail.longitude,
      address: detail.address,
      district: detail.district,
      city: detail.city,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Vị trí trên bản đồ',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () {
                final uri = Uri.parse(
                  'https://www.google.com/maps/search/?api=1&query='
                  '${detail.latitude},${detail.longitude}',
                );
                launchUrl(uri, mode: LaunchMode.externalApplication);
              },
              icon: const Icon(Icons.directions_outlined, size: 18),
              label: const Text('Chỉ đường'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 190,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: OsmWorkspaceMap(workspaces: [summary]),
          ),
        ),
      ],
    );
  }
}

class DetailBottomBar extends StatelessWidget {
  const DetailBottomBar({super.key, required this.state});

  final WorkspaceDetailState state;

  @override
  Widget build(BuildContext context) {
    final hasSlot = state.selectedStart != null && state.selectedEnd != null;
    final slotText = hasSlot
        ? '${formatLocalTimestamp(state.selectedStart!).substring(0, 16)} → '
              '${formatLocalTimestamp(state.selectedEnd!).substring(11, 16)}'
        : 'Chưa chọn ngày & khung giờ';

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (state.slotValidationError != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  state.slotValidationError!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickSlot(context),
                    icon: const Icon(Icons.schedule),
                    label: Text(slotText, overflow: TextOverflow.ellipsis),
                  ),
                ),
                const SizedBox(width: 10),
                FilledButton(
                  onPressed: state.slotValidationError != null
                      ? null
                      : () {
                          if (!hasSlot || state.detail == null) {
                            _pickSlot(context);
                            return;
                          }
                          context.push(
                            AppRoutes.workspaceSeatsOf(
                              '${state.detail!.id}',
                              startTime: formatLocalTimestamp(
                                state.selectedStart!,
                              ),
                              endTime: formatLocalTimestamp(state.selectedEnd!),
                            ),
                          );
                        },
                  child: Text(hasSlot ? 'Chọn chỗ ngồi' : 'Chọn giờ'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickSlot(BuildContext context) async {
    final cubit = context.read<WorkspaceDetailCubit>();
    final res = await showModalBottomSheet<TimeRangeSelection>(
      context: context,
      builder: (_) => WorkspaceTimePickerSheet(
        initialStart: state.selectedStart,
        initialEnd: state.selectedEnd,
      ),
    );
    if (res != null && !res.isCleared && context.mounted) {
      cubit.selectTimeRange(res.start!, res.end!);
    }
  }
}
