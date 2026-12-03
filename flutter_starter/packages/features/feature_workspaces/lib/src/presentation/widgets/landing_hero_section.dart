import 'package:core/module.dart';
import 'package:feature_workspaces/src/data/models/workspace_enums.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/services/device_location_service.dart';
import 'package:feature_workspaces/src/domain/utils/operating_hours_helper.dart';
import 'package:feature_workspaces/src/presentation/cubit/landing_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/landing_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LandingHeroSection extends StatefulWidget {
  const LandingHeroSection({super.key, required this.state});

  final LandingState state;

  @override
  State<LandingHeroSection> createState() => _LandingHeroSectionState();
}

class _LandingHeroSectionState extends State<LandingHeroSection> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cubit = context.read<LandingCubit>();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Tìm không gian làm việc lý tưởng',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 6),
            Text(
              'Đặt bàn làm việc, phòng họp và studio linh hoạt theo giờ.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Tên không gian, quận, thành phố...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () => _goToSearch(_searchController.text),
                  icon: const Icon(Icons.arrow_forward),
                ),
                border: const OutlineInputBorder(),
              ),
              onChanged: cubit.querySuggestions,
              onSubmitted: _goToSearch,
            ),
            if (widget.state.suggestions != null)
              _LandingSuggestionsBox(
                suggestions: widget.state.suggestions!,
                onPickLocation: (loc) => context.push(
                  AppRoutes.workspacesWithQuery(
                    city: loc.city,
                    district: loc.district,
                  ),
                ),
                onPickCategory: (cat) => context.push(
                  AppRoutes.workspacesWithQuery(
                    category: workspaceCategoryToQuery(cat),
                  ),
                ),
              ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: widget.state.isLocatingNearby
                      ? null
                      : () => _findNearby(context),
                  icon: const Icon(Icons.my_location),
                  label: Text(
                    widget.state.isLocatingNearby
                        ? 'Đang định vị...'
                        : 'Tìm gần tôi',
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.workspaces),
                  icon: const Icon(Icons.map_outlined),
                  label: const Text('Bản đồ & Bộ lọc'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _goToSearch(String query) {
    context.read<LandingCubit>().querySuggestions('');
    context.push(AppRoutes.workspacesWithQuery(search: query.trim()));
  }

  Future<void> _findNearby(BuildContext context) async {
    final point = await context.read<LandingCubit>().detectCurrentPoint();
    if (!context.mounted) return;
    if (point != null) {
      context.push(
        AppRoutes.workspacesWithQuery(
          nearby: true,
          lat: point.lat,
          lng: point.lng,
        ),
      );
      return;
    }
    final chosen = await showModalBottomSheet<CityPresetHub>(
      context: context,
      builder: (sheetCtx) => ListView(
        shrinkWrap: true,
        children: [
          const ListTile(title: Text('Chọn khu vực trung tâm để tìm lân cận')),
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
      context.push(
        AppRoutes.workspacesWithQuery(
          nearby: true,
          lat: chosen.point.lat,
          lng: chosen.point.lng,
        ),
      );
    }
  }
}

class _LandingSuggestionsBox extends StatelessWidget {
  const _LandingSuggestionsBox({
    required this.suggestions,
    required this.onPickLocation,
    required this.onPickCategory,
  });

  final WorkspaceSuggestions suggestions;
  final ValueChanged<LocationSuggestion> onPickLocation;
  final ValueChanged<WorkspaceCategory> onPickCategory;

  @override
  Widget build(BuildContext context) {
    if (suggestions.workspaces.isEmpty &&
        suggestions.locations.isEmpty &&
        suggestions.categories.isEmpty) {
      return const SizedBox.shrink();
    }
    return Card(
      margin: const EdgeInsets.only(top: 6),
      child: Column(
        children: [
          ...suggestions.workspaces
              .take(3)
              .map(
                (ws) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.apartment_outlined),
                  title: Text(ws.name),
                  subtitle: Text(ws.district ?? ws.city ?? ''),
                  onTap: () =>
                      context.push(AppRoutes.workspaceDetailOf('${ws.id}')),
                ),
              ),
          ...suggestions.locations
              .take(2)
              .map(
                (loc) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.place_outlined),
                  title: Text(loc.label),
                  onTap: () => onPickLocation(loc),
                ),
              ),
          ...suggestions.categories
              .take(2)
              .map(
                (cat) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.category_outlined),
                  title: Text(cat.label),
                  onTap: () => onPickCategory(cat.category),
                ),
              ),
        ],
      ),
    );
  }
}

class LandingCategoryStrip extends StatelessWidget {
  const LandingCategoryStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: WorkspaceCategory.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = WorkspaceCategory.values[index];
          return ActionChip(
            label: Text(workspaceCategoryLabel(cat)),
            onPressed: () => context.push(
              AppRoutes.workspacesWithQuery(
                category: workspaceCategoryToQuery(cat),
              ),
            ),
          );
        },
      ),
    );
  }
}
