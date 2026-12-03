import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/services/device_location_service.dart';
import 'package:feature_workspaces/src/domain/utils/operating_hours_helper.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_search_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_search_state.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_calendar_sheet.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_filter_sheet.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_search_sections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class WorkspaceSearchPage extends StatelessWidget {
  const WorkspaceSearchPage({super.key, required this.initialFilter});

  final WorkspaceSearchFilter initialFilter;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              getIt<WorkspaceSearchCubit>()..initialize(initialFilter),
        ),
        BlocProvider.value(value: getIt<FavoriteIdsCubit>()),
      ],
      child: const _WorkspaceSearchView(),
    );
  }
}

class _WorkspaceSearchView extends StatefulWidget {
  const _WorkspaceSearchView();

  @override
  State<_WorkspaceSearchView> createState() => _WorkspaceSearchViewState();
}

class _WorkspaceSearchViewState extends State<_WorkspaceSearchView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    final initial = context.read<WorkspaceSearchCubit>().state.filter.search;
    _searchController = TextEditingController(text: initial ?? '');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WorkspaceSearchCubit, WorkspaceSearchState>(
      listenWhen: (prev, curr) =>
          prev.infoMessage != curr.infoMessage ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(msg)));
          context.read<WorkspaceSearchCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        final cubit = context.read<WorkspaceSearchCubit>();
        return Scaffold(
          appBar: AppBar(
            title: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Tìm workspace, quận, khu vực...',
                border: InputBorder.none,
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          cubit.clearSuggestions();
                          cubit.updateFilter(
                            state.filter.copyWith(search: null),
                          );
                        },
                        icon: const Icon(Icons.close, size: 18),
                      ),
              ),
              onChanged: cubit.querySuggestions,
              onSubmitted: (value) {
                cubit.clearSuggestions();
                cubit.updateFilter(
                  state.filter.copyWith(
                    search: value.trim().isEmpty ? null : value.trim(),
                  ),
                );
              },
            ),
            actions: [
              IconButton(
                onPressed: () => cubit.setViewMode(
                  state.viewMode == SearchViewMode.list
                      ? SearchViewMode.map
                      : SearchViewMode.list,
                ),
                icon: Icon(
                  state.viewMode == SearchViewMode.list
                      ? Icons.map_outlined
                      : Icons.view_list_outlined,
                ),
                tooltip: state.viewMode == SearchViewMode.list
                    ? 'Xem bản đồ'
                    : 'Xem danh sách',
              ),
            ],
          ),
          body: Column(
            children: [
              SearchControlsBar(
                state: state,
                onPickTime: () => _pickTime(context, state),
                onToggleNearby: () => _toggleNearby(context, state),
                onOpenFilters: () => _openFilters(context, state),
                onSaveSearch: () => _promptSaveSearch(context),
              ),
              if (state.suggestions != null)
                SearchSuggestionsList(
                  suggestions: state.suggestions!,
                  onApplyQuery: (text) {
                    _searchController.text = text;
                    cubit.clearSuggestions();
                    cubit.updateFilter(state.filter.copyWith(search: text));
                  },
                ),
              Expanded(child: SearchResultBody(state: state)),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickTime(
    BuildContext context,
    WorkspaceSearchState state,
  ) async {
    final cubit = context.read<WorkspaceSearchCubit>();
    final res = await showModalBottomSheet<TimeRangeSelection>(
      context: context,
      builder: (_) =>
          WorkspaceTimePickerSheet(onLoadCalendar: cubit.loadSearchCalendar),
    );
    if (res == null || !context.mounted) return;
    if (res.isCleared) {
      cubit.updateFilter(state.filter.copyWith(startTime: null, endTime: null));
    } else {
      cubit.updateFilter(
        state.filter.copyWith(
          startTime: formatLocalTimestamp(res.start!),
          endTime: formatLocalTimestamp(res.end!),
        ),
      );
    }
  }

  Future<void> _toggleNearby(
    BuildContext context,
    WorkspaceSearchState state,
  ) async {
    final cubit = context.read<WorkspaceSearchCubit>();
    if (state.filter.nearbyOnly) {
      cubit.disableNearby();
      return;
    }
    final ok = await cubit.enableNearbyFromGps();
    if (ok || !context.mounted) return;

    final chosen = await showModalBottomSheet<CityPresetHub>(
      context: context,
      builder: (sheetCtx) => ListView(
        shrinkWrap: true,
        children: [
          const ListTile(title: Text('Chọn vị trí tìm lân cận')),
          ...defaultCityHubs.map(
            (hub) => ListTile(
              leading: const Icon(Icons.location_city_outlined),
              title: Text(hub.label),
              onTap: () => Navigator.of(sheetCtx).pop(hub),
            ),
          ),
        ],
      ),
    );
    if (chosen != null && context.mounted) {
      await cubit.setNearbyCoordinates(chosen.point);
    }
  }

  Future<void> _openFilters(
    BuildContext context,
    WorkspaceSearchState state,
  ) async {
    final cubit = context.read<WorkspaceSearchCubit>();
    final updated = await showModalBottomSheet<WorkspaceSearchFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) => WorkspaceFilterSheet(
        initialFilter: state.filter,
        amenityCatalog: state.amenityCatalog,
      ),
    );
    if (updated != null && context.mounted) {
      cubit.updateFilter(updated);
    }
  }

  Future<void> _promptSaveSearch(BuildContext context) async {
    if (!getIt<SessionReader>().isAuthenticated) {
      context.push(AppRoutes.login);
      return;
    }
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Lưu bộ lọc tìm kiếm'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Tên gợi nhớ (VD: Hải Châu yên tĩnh)',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Huỷ'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(dialogCtx).pop(controller.text.trim()),
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (name != null && name.isNotEmpty && context.mounted) {
      await context.read<WorkspaceSearchCubit>().saveCurrentSearch(name);
    }
  }
}
