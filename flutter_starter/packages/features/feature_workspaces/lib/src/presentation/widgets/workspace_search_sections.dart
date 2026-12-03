import 'package:core/module.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_search_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_search_state.dart';
import 'package:feature_workspaces/src/presentation/widgets/osm_workspace_map.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class SearchControlsBar extends StatelessWidget {
  const SearchControlsBar({
    super.key,
    required this.state,
    required this.onPickTime,
    required this.onToggleNearby,
    required this.onOpenFilters,
    required this.onSaveSearch,
  });

  final WorkspaceSearchState state;
  final VoidCallback onPickTime;
  final VoidCallback onToggleNearby;
  final VoidCallback onOpenFilters;
  final VoidCallback onSaveSearch;

  @override
  Widget build(BuildContext context) {
    final hasSlot = state.filter.startTime != null;
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          FilterChip(
            avatar: const Icon(Icons.tune, size: 16),
            label: const Text('Bộ lọc'),
            selected:
                state.filter.category != null ||
                state.filter.amenityIds.isNotEmpty ||
                state.filter.minPrice != null ||
                state.filter.district != null,
            onSelected: (_) => onOpenFilters(),
          ),
          const SizedBox(width: 8),
          FilterChip(
            avatar: const Icon(Icons.my_location, size: 16),
            label: Text(state.isLocating ? 'Định vị...' : 'Gần tôi'),
            selected: state.filter.nearbyOnly,
            onSelected: (_) => onToggleNearby(),
          ),
          const SizedBox(width: 8),
          FilterChip(
            avatar: const Icon(Icons.schedule, size: 16),
            label: Text(hasSlot ? 'Đã chọn giờ' : 'Ngày giờ'),
            selected: hasSlot,
            onSelected: (_) => onPickTime(),
          ),
          const SizedBox(width: 8),
          ActionChip(
            avatar: const Icon(Icons.bookmark_add_outlined, size: 16),
            label: const Text('Lưu bộ lọc'),
            onPressed: onSaveSearch,
          ),
        ],
      ),
    );
  }
}

class SearchSuggestionsList extends StatelessWidget {
  const SearchSuggestionsList({
    super.key,
    required this.suggestions,
    required this.onApplyQuery,
  });

  final WorkspaceSuggestions suggestions;
  final ValueChanged<String> onApplyQuery;

  @override
  Widget build(BuildContext context) {
    final items = [
      ...suggestions.workspaces
          .take(3)
          .map(
            (w) => ListTile(
              dense: true,
              leading: const Icon(Icons.apartment_outlined),
              title: Text(w.name),
              onTap: () {
                context.read<WorkspaceSearchCubit>().clearSuggestions();
                context.push(AppRoutes.workspaceDetailOf('${w.id}'));
              },
            ),
          ),
      ...suggestions.locations
          .take(3)
          .map(
            (l) => ListTile(
              dense: true,
              leading: const Icon(Icons.place_outlined),
              title: Text(l.label),
              onTap: () => onApplyQuery(l.district ?? l.city ?? l.label),
            ),
          ),
    ];
    if (items.isEmpty) return const SizedBox.shrink();
    return Material(
      elevation: 2,
      child: Column(mainAxisSize: MainAxisSize.min, children: items),
    );
  }
}

class SearchResultBody extends StatelessWidget {
  const SearchResultBody({super.key, required this.state});

  final WorkspaceSearchState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<WorkspaceSearchCubit>();
    if (state.isLoading && state.items.isEmpty) {
      return const LoadingView();
    }
    if (state.errorMessage != null && state.items.isEmpty) {
      return ErrorView(
        message: state.errorMessage!,
        onRetry: cubit.executeSearch,
      );
    }
    if (state.items.isEmpty) {
      return const EmptyView(
        message: 'Không tìm thấy không gian phù hợp bộ lọc hiện tại.',
      );
    }
    if (state.viewMode == SearchViewMode.map) {
      final userLoc = state.filter.lat != null && state.filter.lng != null
          ? GeoPoint(lat: state.filter.lat!, lng: state.filter.lng!)
          : null;
      return OsmWorkspaceMap(
        workspaces: state.items,
        userLocation: userLoc,
        selectedWorkspace: state.selectedMapWorkspace,
        onSelectWorkspace: cubit.selectMapWorkspace,
      );
    }
    return RefreshIndicator(
      onRefresh: cubit.executeSearch,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: state.items.length + (state.hasNext ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index >= state.items.length) {
            return Center(
              child: OutlinedButton(
                onPressed: state.isLoadingMore ? null : cubit.loadMore,
                child: state.isLoadingMore
                    ? const CircularProgressIndicator()
                    : Text(
                        'Tải thêm (${state.items.length}/${state.totalElements})',
                      ),
              ),
            );
          }
          return WorkspaceCard(workspace: state.items[index]);
        },
      ),
    );
  }
}
