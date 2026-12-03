import 'package:core/core.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';

abstract interface class WorkspacesRepository {
  Future<Result<List<WorkspaceSummary>>> getFeaturedWorkspaces();

  Future<Result<WorkspacePage>> searchWorkspaces(WorkspaceSearchFilter filter);

  Future<Result<WorkspacePage>> getNearbyWorkspaces({
    required double lat,
    required double lng,
    double radiusKm = 10.0,
    int page = 1,
    int size = 20,
  });

  Future<Result<WorkspaceSuggestions>> getSearchSuggestions(String query);

  Future<Result<SearchCalendarResult>> getSearchCalendar({
    required String from,
    required String to,
    int? workspaceId,
    WorkspaceSearchFilter? filters,
  });

  Future<Result<List<AmenityCatalogItem>>> getAmenityCatalog();

  Future<Result<WorkspaceDetail>> getWorkspaceDetail(int workspaceId);

  Future<Result<List<WorkspaceMediaItem>>> getWorkspaceMedia(int workspaceId);

  Future<Result<List<WorkspaceAmenityItem>>> getWorkspaceAmenities(
    int workspaceId,
  );

  Future<Result<List<WorkspaceOperatingHour>>> getWorkspaceOperatingHours(
    int workspaceId,
  );

  Future<Result<List<WorkspaceFloorSummary>>> getWorkspaceFloorMaps(
    int workspaceId,
  );

  Future<Result<WorkspaceReviewsSummary>> getWorkspaceReviews(
    int workspaceId, {
    int? resourceId,
  });

  Future<Result<bool>> toggleReviewHelpful({
    required int workspaceId,
    required int reviewId,
  });

  Future<Result<WorkspacePersonalPreferences?>> getPersonalPreferences();

  Future<Result<Set<int>>> getMyFavoriteIds();

  Future<Result<List<WorkspaceSummary>>> getMyFavorites({
    int page = 1,
    int size = 20,
  });

  Future<Result<bool>> addFavorite(int workspaceId);

  Future<Result<bool>> removeFavorite(int workspaceId);

  Future<Result<List<SavedSearchFilter>>> getMySavedSearches();

  Future<Result<SavedSearchFilter>> createSavedSearch({
    required String name,
    required SavedSearchCriteria criteria,
  });

  Future<Result<void>> deleteSavedSearch(int id);
}
