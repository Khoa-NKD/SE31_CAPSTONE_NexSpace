import 'package:core/module.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class OsmWorkspacePreviewSheet extends StatelessWidget {
  const OsmWorkspacePreviewSheet({
    super.key,
    required this.workspace,
    required this.onClose,
  });

  final WorkspaceSummary workspace;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final price = workspace.pricePerHour != null
        ? '${NumberFormat('#,##0', 'vi_VN').format(workspace.pricePerHour)}đ/giờ'
        : 'Xem chi tiết';
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    workspace.name,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: onClose,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            Text(
              '${workspace.district ?? ''}, ${workspace.city ?? ''} • $price',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                FilledButton(
                  onPressed: () => context.push(
                    AppRoutes.workspaceDetailOf('${workspace.id}'),
                  ),
                  child: const Text('Xem chi tiết'),
                ),
                if (workspace.latitude != null && workspace.longitude != null)
                  OutlinedButton.icon(
                    onPressed: () {
                      final uri = Uri.parse(
                        'https://www.google.com/maps/search/?api=1&query='
                        '${workspace.latitude},${workspace.longitude}',
                      );
                      launchUrl(uri, mode: LaunchMode.externalApplication);
                    },
                    icon: const Icon(Icons.directions_outlined),
                    label: const Text('Chỉ đường'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
