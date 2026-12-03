import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/utils/operating_hours_helper.dart';
import 'package:flutter/material.dart';

class FilterHeaderBar extends StatelessWidget {
  const FilterHeaderBar({super.key, required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 12, 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Bộ lọc nâng cao',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          TextButton(onPressed: onReset, child: const Text('Đặt lại')),
        ],
      ),
    );
  }
}

class FilterLocationInputs extends StatelessWidget {
  const FilterLocationInputs({
    super.key,
    required this.cityController,
    required this.districtController,
  });

  final TextEditingController cityController;
  final TextEditingController districtController;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: cityController,
            decoration: const InputDecoration(labelText: 'Thành phố'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: districtController,
            decoration: const InputDecoration(labelText: 'Quận / Huyện'),
          ),
        ),
      ],
    );
  }
}

class FilterCategoryAndSeatChips extends StatelessWidget {
  const FilterCategoryAndSeatChips({
    super.key,
    required this.selectedCategory,
    required this.selectedResources,
    required this.onCategoryChanged,
    required this.onToggleResource,
  });

  final WorkspaceCategory? selectedCategory;
  final List<ResourceCategoryType> selectedResources;
  final ValueChanged<WorkspaceCategory?> onCategoryChanged;
  final ValueChanged<ResourceCategoryType> onToggleResource;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Loại hình không gian',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: WorkspaceCategory.values
              .map(
                (cat) => ChoiceChip(
                  label: Text(workspaceCategoryLabel(cat)),
                  selected: selectedCategory == cat,
                  onSelected: (selected) =>
                      onCategoryChanged(selected ? cat : null),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 14),
        Text('Loại chỗ ngồi', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            FilterChip(
              label: const Text('Bàn làm việc (Desk)'),
              selected: selectedResources.contains(ResourceCategoryType.desk),
              onSelected: (_) => onToggleResource(ResourceCategoryType.desk),
            ),
            FilterChip(
              label: const Text('Phòng họp / Riêng (Room)'),
              selected: selectedResources.contains(ResourceCategoryType.room),
              onSelected: (_) => onToggleResource(ResourceCategoryType.room),
            ),
          ],
        ),
      ],
    );
  }
}

class FilterPriceAndRatingSection extends StatelessWidget {
  const FilterPriceAndRatingSection({
    super.key,
    required this.minPriceController,
    required this.maxPriceController,
    required this.minRating,
    required this.sortBy,
    required this.sortDir,
    required this.onMinRatingChanged,
    required this.onSortChanged,
  });

  final TextEditingController minPriceController;
  final TextEditingController maxPriceController;
  final double? minRating;
  final String? sortBy;
  final String sortDir;
  final ValueChanged<double?> onMinRatingChanged;
  final void Function(String? sortBy, String sortDir) onSortChanged;

  @override
  Widget build(BuildContext context) {
    final sortKey = '${sortBy ?? 'default'}:$sortDir';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: minPriceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Giá tối thiểu'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: maxPriceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Giá tối đa'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<double?>(
          initialValue: minRating,
          decoration: const InputDecoration(labelText: 'Đánh giá tối thiểu'),
          items: const [
            DropdownMenuItem(value: null, child: Text('Tất cả')),
            DropdownMenuItem(value: 3.5, child: Text('Từ 3.5 sao trở lên')),
            DropdownMenuItem(value: 4.0, child: Text('Từ 4.0 sao trở lên')),
            DropdownMenuItem(value: 4.5, child: Text('Từ 4.5 sao trở lên')),
          ],
          onChanged: onMinRatingChanged,
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(
          initialValue: sortKey,
          decoration: const InputDecoration(labelText: 'Sắp xếp'),
          items: const [
            DropdownMenuItem(value: 'default:desc', child: Text('Mới nhất')),
            DropdownMenuItem(
              value: 'popular:desc',
              child: Text('Phổ biến nhất'),
            ),
            DropdownMenuItem(value: 'rating:desc', child: Text('Đánh giá cao')),
            DropdownMenuItem(
              value: 'pricePerHour:asc',
              child: Text('Giá thấp → cao'),
            ),
            DropdownMenuItem(
              value: 'pricePerHour:desc',
              child: Text('Giá cao → thấp'),
            ),
          ],
          onChanged: (value) {
            if (value == null) return;
            final parts = value.split(':');
            onSortChanged(parts[0] == 'default' ? null : parts[0], parts[1]);
          },
        ),
      ],
    );
  }
}
