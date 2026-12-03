import 'package:feature_workspaces/src/data/models/workspace_enums.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';

Map<String, dynamic> buildWorkspaceFilterQueryParams(
  WorkspaceSearchFilter filter, {
  bool includePaging = true,
}) {
  final map = <String, dynamic>{};
  if (includePaging) {
    map['page'] = filter.page;
    map['size'] = filter.size;
    if (filter.sortBy != null && filter.sortBy!.isNotEmpty) {
      map['sortBy'] = filter.sortBy;
      map['sortDir'] = filter.sortDir;
    }
  }
  if (filter.search != null && filter.search!.trim().isNotEmpty) {
    map['search'] = filter.search!.trim();
  }
  if (filter.category != null) {
    map['category'] = workspaceCategoryToQuery(filter.category!);
  }
  if (filter.city != null && filter.city!.trim().isNotEmpty) {
    map['city'] = filter.city!.trim();
  }
  if (filter.district != null && filter.district!.trim().isNotEmpty) {
    map['district'] = filter.district!.trim();
  }
  if (filter.minPrice != null) map['minPrice'] = filter.minPrice;
  if (filter.maxPrice != null) map['maxPrice'] = filter.maxPrice;
  if (filter.minRating != null) map['minRating'] = filter.minRating;
  if (filter.amenityIds.isNotEmpty) {
    map['amenityIds'] = filter.amenityIds.join(',');
  }
  if (filter.resourceCategories.isNotEmpty) {
    map['resourceCategories'] = filter.resourceCategories
        .map((c) => c == ResourceCategoryType.desk ? 'DESK' : 'ROOM')
        .join(',');
  }
  if (filter.startTime != null && filter.startTime!.isNotEmpty) {
    map['startTime'] = filter.startTime;
  }
  if (filter.endTime != null && filter.endTime!.isNotEmpty) {
    map['endTime'] = filter.endTime;
  }
  if (filter.lat != null) map['lat'] = filter.lat;
  if (filter.lng != null) map['lng'] = filter.lng;
  return map;
}
