import 'package:core/module.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_state.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_detail_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_detail_state.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_detail_bottom_and_map.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_detail_sections.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_reviews_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class WorkspaceDetailPage extends StatelessWidget {
  const WorkspaceDetailPage({super.key, required this.workspaceId});

  final int workspaceId;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<WorkspaceDetailCubit>()..load(workspaceId),
        ),
        BlocProvider.value(value: getIt<FavoriteIdsCubit>()),
      ],
      child: _WorkspaceDetailView(workspaceId: workspaceId),
    );
  }
}

class _WorkspaceDetailView extends StatelessWidget {
  const _WorkspaceDetailView({required this.workspaceId});

  final int workspaceId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkspaceDetailCubit, WorkspaceDetailState>(
      builder: (context, state) {
        final detail = state.detail;
        return Scaffold(
          appBar: AppBar(
            title: Text(detail?.name ?? 'Chi tiết không gian'),
            actions: [
              IconButton(
                onPressed: () {
                  Clipboard.setData(
                    ClipboardData(
                      text:
                          '${detail?.name ?? 'NexSpace'} (/workspaces/$workspaceId)',
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Đã sao chép thông tin chia sẻ'),
                    ),
                  );
                },
                icon: const Icon(Icons.share_outlined),
              ),
              _DetailFavoriteButton(workspaceId: workspaceId),
            ],
          ),
          body: _DetailBody(workspaceId: workspaceId, state: state),
          bottomNavigationBar: detail == null
              ? null
              : DetailBottomBar(state: state),
        );
      },
    );
  }
}

class _DetailFavoriteButton extends StatelessWidget {
  const _DetailFavoriteButton({required this.workspaceId});

  final int workspaceId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteIdsCubit, FavoriteIdsState>(
      builder: (context, favState) {
        final isFav = favState.favoriteIds.contains(workspaceId);
        return IconButton(
          onPressed: () async {
            final allowed = await context
                .read<FavoriteIdsCubit>()
                .toggleFavorite(workspaceId);
            if (!allowed && context.mounted) {
              context.push(AppRoutes.login);
            }
          },
          icon: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: isFav ? Colors.redAccent : null,
          ),
        );
      },
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.workspaceId, required this.state});

  final int workspaceId;
  final WorkspaceDetailState state;

  @override
  Widget build(BuildContext context) {
    if (state.isLoading && state.detail == null) {
      return const LoadingView();
    }
    final detail = state.detail;
    if (detail == null) {
      return ErrorView(
        message: state.errorMessage ?? 'Không tải được chi tiết không gian',
        onRetry: () => context.read<WorkspaceDetailCubit>().load(workspaceId),
      );
    }

    return RefreshIndicator(
      onRefresh: () => context.read<WorkspaceDetailCubit>().load(workspaceId),
      child: ListView(
        children: [
          WorkspaceMediaGallery(media: state.media),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (detail.holidayClosure != null) ...[
                  WorkspaceHolidayBanner(closure: detail.holidayClosure!),
                  const SizedBox(height: 12),
                ],
                DetailOverviewSection(detail: detail),
                const SizedBox(height: 16),
                if (detail.latitude != null && detail.longitude != null) ...[
                  DetailMapPreview(detail: detail),
                  const SizedBox(height: 16),
                ],
                WorkspaceAmenitiesSection(amenities: state.amenities),
                const SizedBox(height: 16),
                WorkspaceFloorsPreviewSection(floors: state.floorMaps),
                const SizedBox(height: 16),
                WorkspaceOperatingHoursSection(
                  operatingHours: state.operatingHours,
                  cancellationRules: detail.cancellationRules,
                ),
                const SizedBox(height: 16),
                WorkspaceReviewsSection(
                  summary: state.reviews,
                  onToggleHelpful: (reviewId) async {
                    final allowed = await context
                        .read<WorkspaceDetailCubit>()
                        .toggleReviewHelpful(reviewId);
                    if (!allowed && context.mounted) {
                      context.push(AppRoutes.login);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
