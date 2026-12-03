import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_filter_sections.dart';
import 'package:flutter/material.dart';

class WorkspaceFilterSheet extends StatefulWidget {
  const WorkspaceFilterSheet({
    super.key,
    required this.initialFilter,
    required this.amenityCatalog,
  });

  final WorkspaceSearchFilter initialFilter;
  final List<AmenityCatalogItem> amenityCatalog;

  @override
  State<WorkspaceFilterSheet> createState() => _WorkspaceFilterSheetState();
}

class _WorkspaceFilterSheetState extends State<WorkspaceFilterSheet> {
  late final TextEditingController _cityController;
  late final TextEditingController _districtController;
  late final TextEditingController _minPriceController;
  late final TextEditingController _maxPriceController;
  WorkspaceCategory? _category;
  late List<ResourceCategoryType> _resourceCategories;
  late List<int> _amenityIds;
  double? _minRating;
  String? _sortBy;
  String _sortDir = 'desc';

  @override
  void initState() {
    super.initState();
    final f = widget.initialFilter;
    _cityController = TextEditingController(text: f.city ?? '');
    _districtController = TextEditingController(text: f.district ?? '');
    _minPriceController = TextEditingController(
      text: f.minPrice?.toInt().toString() ?? '',
    );
    _maxPriceController = TextEditingController(
      text: f.maxPrice?.toInt().toString() ?? '',
    );
    _category = f.category;
    _resourceCategories = List.of(f.resourceCategories);
    _amenityIds = List.of(f.amenityIds);
    _minRating = f.minRating;
    _sortBy = f.sortBy;
    _sortDir = f.sortDir;
  }

  @override
  void dispose() {
    _cityController.dispose();
    _districtController.dispose();
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) => Column(
        children: [
          FilterHeaderBar(onReset: _resetAll),
          Expanded(
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.all(20),
              children: [
                FilterLocationInputs(
                  cityController: _cityController,
                  districtController: _districtController,
                ),
                const SizedBox(height: 16),
                FilterCategoryAndSeatChips(
                  selectedCategory: _category,
                  selectedResources: _resourceCategories,
                  onCategoryChanged: (c) => setState(() => _category = c),
                  onToggleResource: _toggleResource,
                ),
                const SizedBox(height: 16),
                FilterPriceAndRatingSection(
                  minPriceController: _minPriceController,
                  maxPriceController: _maxPriceController,
                  minRating: _minRating,
                  sortBy: _sortBy,
                  sortDir: _sortDir,
                  onMinRatingChanged: (r) => setState(() => _minRating = r),
                  onSortChanged: (by, dir) => setState(() {
                    _sortBy = by;
                    _sortDir = dir;
                  }),
                ),
                if (widget.amenityCatalog.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    'Tiện ích',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.amenityCatalog
                        .map(
                          (item) => FilterChip(
                            label: Text(item.name),
                            selected: _amenityIds.contains(item.id),
                            onSelected: (selected) => setState(() {
                              if (selected) {
                                _amenityIds.add(item.id);
                              } else {
                                _amenityIds.remove(item.id);
                              }
                            }),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _apply,
                child: const Text('Áp dụng bộ lọc'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleResource(ResourceCategoryType type) {
    setState(() {
      if (_resourceCategories.contains(type)) {
        _resourceCategories.remove(type);
      } else {
        _resourceCategories.add(type);
      }
    });
  }

  void _resetAll() {
    setState(() {
      _cityController.clear();
      _districtController.clear();
      _minPriceController.clear();
      _maxPriceController.clear();
      _category = null;
      _resourceCategories = [];
      _amenityIds = [];
      _minRating = null;
      _sortBy = null;
      _sortDir = 'desc';
    });
  }

  void _apply() {
    Navigator.of(context).pop(
      widget.initialFilter.copyWith(
        city: _cityController.text.trim().isEmpty
            ? null
            : _cityController.text.trim(),
        district: _districtController.text.trim().isEmpty
            ? null
            : _districtController.text.trim(),
        category: _category,
        resourceCategories: _resourceCategories,
        amenityIds: _amenityIds,
        minPrice: double.tryParse(_minPriceController.text.trim()),
        maxPrice: double.tryParse(_maxPriceController.text.trim()),
        minRating: _minRating,
        sortBy: _sortBy,
        sortDir: _sortDir,
        nearbyOnly: false,
      ),
    );
  }
}
