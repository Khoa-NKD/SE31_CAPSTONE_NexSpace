import 'package:cached_network_image/cached_network_image.dart';
import 'package:core/module.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/utils/operating_hours_helper.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class WorkspaceCard extends StatelessWidget {
  const WorkspaceCard({
    super.key,
    required this.workspace,
    this.matchReasons = const [],
    this.compact = false,
  });

  final WorkspaceSummary workspace;
  final List<String> matchReasons;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () =>
            context.push(AppRoutes.workspaceDetailOf('${workspace.id}')),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _WorkspaceCoverHeader(workspace: workspace, compact: compact),
            Padding(
              padding: const EdgeInsets.all(14),
              child: _WorkspaceCardInfo(
                workspace: workspace,
                matchReasons: matchReasons,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkspaceCoverHeader extends StatelessWidget {
  const _WorkspaceCoverHeader({required this.workspace, required this.compact});

  final WorkspaceSummary workspace;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final imageUrl = workspace.coverImageUrl;

    return Stack(
      children: [
        SizedBox(
          height: compact ? 140 : 176,
          width: double.infinity,
          child: imageUrl != null && imageUrl.isNotEmpty
              ? CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => Container(
                    color: colorScheme.surfaceContainerHighest,
                    child: const Center(child: Icon(Icons.apartment_outlined)),
                  ),
                  errorWidget: (_, _, _) => Container(
                    color: colorScheme.surfaceContainerHighest,
                    child: const Center(
                      child: Icon(Icons.broken_image_outlined),
                    ),
                  ),
                )
              : Container(
                  color: colorScheme.surfaceContainerHighest,
                  child: const Center(
                    child: Icon(Icons.workspaces_outlined, size: 40),
                  ),
                ),
        ),
        Positioned(
          top: 10,
          left: 10,
          child: Chip(
            visualDensity: VisualDensity.compact,
            label: Text(workspaceCategoryLabel(workspace.category)),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: _FavoriteHeartButton(workspaceId: workspace.id),
        ),
      ],
    );
  }
}

class _FavoriteHeartButton extends StatelessWidget {
  const _FavoriteHeartButton({required this.workspaceId});

  final int workspaceId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteIdsCubit, FavoriteIdsState>(
      builder: (context, favState) {
        final isFav = favState.favoriteIds.contains(workspaceId);
        return Material(
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.9),
          shape: const CircleBorder(),
          child: IconButton(
            visualDensity: VisualDensity.compact,
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.redAccent : null,
            ),
            onPressed: () async {
              final allowed = await context
                  .read<FavoriteIdsCubit>()
                  .toggleFavorite(workspaceId);
              if (!allowed && context.mounted) {
                context.push(AppRoutes.login);
              }
            },
          ),
        );
      },
    );
  }
}

class _WorkspaceCardInfo extends StatelessWidget {
  const _WorkspaceCardInfo({
    required this.workspace,
    required this.matchReasons,
  });

  final WorkspaceSummary workspace;
  final List<String> matchReasons;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locationParts = [
      if (workspace.district != null && workspace.district!.isNotEmpty)
        workspace.district!,
      if (workspace.city != null && workspace.city!.isNotEmpty) workspace.city!,
    ];
    final locationText = locationParts.isNotEmpty
        ? locationParts.join(', ')
        : (workspace.address ?? 'Đang cập nhật địa chỉ');
    final priceText = workspace.pricePerHour != null
        ? '${NumberFormat('#,##0', 'vi_VN').format(workspace.pricePerHour)}đ/giờ'
        : 'Xem chi tiết giá';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          workspace.name,
          style: theme.textTheme.titleMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          locationText,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        _WorkspaceStatsRow(workspace: workspace, priceText: priceText),
        if (matchReasons.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: matchReasons
                .take(2)
                .map(
                  (reason) => Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text(reason, style: theme.textTheme.labelSmall),
                  ),
                )
                .toList(),
          ),
        ],
      ],
    );
  }
}

class _WorkspaceStatsRow extends StatelessWidget {
  const _WorkspaceStatsRow({required this.workspace, required this.priceText});

  final WorkspaceSummary workspace;
  final String priceText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Wrap(
      spacing: 10,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          priceText,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        if (workspace.rating != null && workspace.rating! > 0)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star, size: 16, color: Colors.amber),
              const SizedBox(width: 2),
              Text(
                '${workspace.rating!.toStringAsFixed(1)} (${workspace.reviewsCount ?? 0})',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        if (workspace.distanceKm != null)
          Text(
            'Cách ${workspace.distanceKm!.toStringAsFixed(1)} km',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.secondary,
            ),
          ),
      ],
    );
  }
}
