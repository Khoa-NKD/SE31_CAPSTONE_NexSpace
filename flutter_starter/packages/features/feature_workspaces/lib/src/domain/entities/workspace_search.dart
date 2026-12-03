import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace_search.freezed.dart';

@freezed
abstract class GeoPoint with _$GeoPoint {
  const factory GeoPoint({required double lat, required double lng}) =
      _GeoPoint;
}

@freezed
abstract class WorkspaceSearchFilter with _$WorkspaceSearchFilter {
  const factory WorkspaceSearchFilter({
    String? search,
    WorkspaceCategory? category,
    String? city,
    String? district,
    double? minPrice,
    double? maxPrice,
    @Default(<int>[]) List<int> amenityIds,
    @Default(<ResourceCategoryType>[])
    List<ResourceCategoryType> resourceCategories,
    double? minRating,
    String? startTime,
    String? endTime,
    double? lat,
    double? lng,
    @Default(10.0) double radiusKm,
    @Default(false) bool nearbyOnly,
    String? sortBy,
    @Default('desc') String sortDir,
    @Default(1) int page,
    @Default(12) int size,
  }) = _WorkspaceSearchFilter;
}

@freezed
abstract class WorkspacePage with _$WorkspacePage {
  const factory WorkspacePage({
    @Default(<WorkspaceSummary>[]) List<WorkspaceSummary> items,
    @Default(1) int page,
    @Default(12) int size,
    @Default(0) int totalElements,
    @Default(0) int totalPages,
    @Default(false) bool hasNext,
  }) = _WorkspacePage;
}

@freezed
abstract class WorkspaceItemSuggestion with _$WorkspaceItemSuggestion {
  const factory WorkspaceItemSuggestion({
    required int id,
    required String name,
    String? address,
    String? district,
    String? city,
    WorkspaceCategory? category,
    String? coverImageUrl,
    double? pricePerHour,
    double? rating,
  }) = _WorkspaceItemSuggestion;
}

@freezed
abstract class LocationSuggestion with _$LocationSuggestion {
  const factory LocationSuggestion({
    required String label,
    required String type,
    String? city,
    String? district,
  }) = _LocationSuggestion;
}

@freezed
abstract class CategorySuggestion with _$CategorySuggestion {
  const factory CategorySuggestion({
    required WorkspaceCategory category,
    required String label,
    String? description,
  }) = _CategorySuggestion;
}

@freezed
abstract class WorkspaceSuggestions with _$WorkspaceSuggestions {
  const factory WorkspaceSuggestions({
    @Default(<WorkspaceItemSuggestion>[])
    List<WorkspaceItemSuggestion> workspaces,
    @Default(<LocationSuggestion>[]) List<LocationSuggestion> locations,
    @Default(<CategorySuggestion>[]) List<CategorySuggestion> categories,
  }) = _WorkspaceSuggestions;
}

@freezed
abstract class SearchCalendarInterval with _$SearchCalendarInterval {
  const factory SearchCalendarInterval({
    required String start,
    required String end,
  }) = _SearchCalendarInterval;
}

@freezed
abstract class SearchCalendarResult with _$SearchCalendarResult {
  const factory SearchCalendarResult({
    required String from,
    required String to,
    required String timezone,
    @Default(<SearchCalendarInterval>[]) List<SearchCalendarInterval> intervals,
  }) = _SearchCalendarResult;
}

@freezed
abstract class SavedSearchCriteria with _$SavedSearchCriteria {
  const factory SavedSearchCriteria({
    String? search,
    String? category,
    String? city,
    String? district,
    double? minPrice,
    double? maxPrice,
    @Default(<int>[]) List<int> amenityIds,
    @Default(<String>[]) List<String> seatTypes,
    double? minRating,
    String? sortBy,
    String? sortOrder,
  }) = _SavedSearchCriteria;
}

@freezed
abstract class SavedSearchFilter with _$SavedSearchFilter {
  const factory SavedSearchFilter({
    required int id,
    required String name,
    required SavedSearchCriteria criteria,
    String? createdAt,
  }) = _SavedSearchFilter;
}

@freezed
abstract class WorkspaceReviewItem with _$WorkspaceReviewItem {
  const factory WorkspaceReviewItem({
    required int id,
    required String authorName,
    String? avatarUrl,
    required int rating,
    String? content,
    @Default(<String, int>{}) Map<String, int> dimensionRatings,
    @Default(<String>[]) List<String> photoUrls,
    String? organizerReply,
    String? repliedAt,
    String? createdAt,
    int? resourceId,
    String? resourceName,
    String? resourceCode,
    @Default(0) int helpfulCount,
    @Default(false) bool userHasReacted,
  }) = _WorkspaceReviewItem;
}

@freezed
abstract class WorkspaceReviewsSummary with _$WorkspaceReviewsSummary {
  const factory WorkspaceReviewsSummary({
    @Default(0) double averageRating,
    @Default(0) int totalReviews,
    @Default(<String, double>{}) Map<String, double> dimensionAverages,
    @Default(<WorkspaceReviewItem>[]) List<WorkspaceReviewItem> reviews,
  }) = _WorkspaceReviewsSummary;
}

@freezed
abstract class WorkspacePersonalPreferences
    with _$WorkspacePersonalPreferences {
  const factory WorkspacePersonalPreferences({
    @Default(<String>[]) List<String> districts,
    @Default(<int>[]) List<int> amenityIds,
    double? budgetMin,
    double? budgetMax,
    String? resourceCategory,
    String? noiseLevel,
    String? purpose,
  }) = _WorkspacePersonalPreferences;
}
