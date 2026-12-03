import 'package:core/core.dart';
import 'package:feature_workspaces/src/data/models/personalization_models.dart';
import 'package:feature_workspaces/src/data/remote/customer_personalization_api.dart';
import 'package:feature_workspaces/src/data/remote/public_workspaces_api.dart';
import 'package:feature_workspaces/src/data/repositories/workspaces_query_builder.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:network/network.dart';

class WorkspacesRepositoryImpl implements WorkspacesRepository {
  const WorkspacesRepositoryImpl(
    this._publicApi,
    this._personalizationApi,
    this._sessionReader,
  );

  final PublicWorkspacesApi _publicApi;
  final CustomerPersonalizationApi _personalizationApi;
  final SessionReader _sessionReader;

  @override
  Future<Result<List<WorkspaceSummary>>> getFeaturedWorkspaces() =>
      guard(() async {
        final response = await _publicApi.getFeaturedWorkspaces();
        return response.data.map((e) => e.toEntity()).toList();
      });

  @override
  Future<Result<WorkspacePage>> searchWorkspaces(
    WorkspaceSearchFilter filter,
  ) => guard(() async {
    final response = await _publicApi.searchWorkspaces(
      buildWorkspaceFilterQueryParams(filter),
    );
    final page = response.data;
    return WorkspacePage(
      items: page.items.map((e) => e.toEntity()).toList(),
      page: page.currentPage,
      size: page.limit,
      totalElements: page.total,
      totalPages: page.totalPages,
      hasNext: page.hasNext,
    );
  });

  @override
  Future<Result<WorkspacePage>> getNearbyWorkspaces({
    required double lat,
    required double lng,
    double radiusKm = 10.0,
    int page = 1,
    int size = 20,
  }) => guard(() async {
    final response = await _publicApi.getNearbyWorkspaces(
      lat,
      lng,
      radiusKm,
      page,
      size,
    );
    final paged = response.data;
    return WorkspacePage(
      items: paged.items.map((e) => e.toEntity()).toList(),
      page: paged.currentPage,
      size: paged.limit,
      totalElements: paged.total,
      totalPages: paged.totalPages,
      hasNext: paged.hasNext,
    );
  });

  @override
  Future<Result<WorkspaceSuggestions>> getSearchSuggestions(String query) =>
      guard(() async {
        final response = await _publicApi.getSearchSuggestions(query);
        return response.data.toEntity();
      });

  @override
  Future<Result<SearchCalendarResult>> getSearchCalendar({
    required String from,
    required String to,
    int? workspaceId,
    WorkspaceSearchFilter? filters,
  }) => guard(() async {
    final params = <String, dynamic>{'from': from, 'to': to};
    if (workspaceId != null) params['workspaceId'] = workspaceId;
    if (filters != null) {
      params.addAll(
        buildWorkspaceFilterQueryParams(filters, includePaging: false),
      );
    }
    final response = await _publicApi.getSearchCalendar(params);
    return response.data.toEntity();
  });

  @override
  Future<Result<List<AmenityCatalogItem>>> getAmenityCatalog() =>
      guard(() async {
        final response = await _publicApi.getAmenityCatalog();
        return response.data
            .where((a) => a.active)
            .map((a) => a.toEntity())
            .toList();
      });

  @override
  Future<Result<WorkspaceDetail>> getWorkspaceDetail(int workspaceId) =>
      guard(() async {
        final response = await _publicApi.getWorkspaceDetail(workspaceId);
        return response.data.toEntity();
      });

  @override
  Future<Result<List<WorkspaceMediaItem>>> getWorkspaceMedia(int workspaceId) =>
      guard(() async {
        final response = await _publicApi.getWorkspaceMedia(workspaceId);
        return response.data.map((e) => e.toEntity()).toList();
      });

  @override
  Future<Result<List<WorkspaceAmenityItem>>> getWorkspaceAmenities(
    int workspaceId,
  ) => guard(() async {
    final response = await _publicApi.getWorkspaceAmenities(workspaceId);
    return response.data.map((e) => e.toEntity()).toList();
  });

  @override
  Future<Result<List<WorkspaceOperatingHour>>> getWorkspaceOperatingHours(
    int workspaceId,
  ) => guard(() async {
    final response = await _publicApi.getWorkspaceOperatingHours(workspaceId);
    return response.data.map((e) => e.toEntity()).toList();
  });

  @override
  Future<Result<List<WorkspaceFloorSummary>>> getWorkspaceFloorMaps(
    int workspaceId,
  ) => guard(() async {
    final response = await _publicApi.getWorkspaceFloorMaps(workspaceId);
    return response.data.map((e) => e.toEntity()).toList();
  });

  @override
  Future<Result<WorkspaceReviewsSummary>> getWorkspaceReviews(
    int workspaceId, {
    int? resourceId,
  }) => guard(() async {
    final response = await _publicApi.getWorkspaceReviews(
      workspaceId,
      resourceId,
    );
    return response.data.toEntity();
  });

  @override
  Future<Result<bool>> toggleReviewHelpful({
    required int workspaceId,
    required int reviewId,
  }) => guard(() async {
    final response = await _publicApi.toggleReviewHelpful(
      workspaceId,
      reviewId,
    );
    return response.data;
  });

  @override
  Future<Result<WorkspacePersonalPreferences?>> getPersonalPreferences() async {
    if (!_sessionReader.isAuthenticated) {
      return const Ok(null);
    }
    return guard(() async {
      final response = await _personalizationApi.getPersonalPreferences();
      return response.data.toEntity();
    });
  }

  @override
  Future<Result<Set<int>>> getMyFavoriteIds() async {
    if (!_sessionReader.isAuthenticated) {
      return const Ok(<int>{});
    }
    return guard(() async {
      final response = await _personalizationApi.getMyFavoriteIds();
      return response.data.toSet();
    });
  }

  @override
  Future<Result<List<WorkspaceSummary>>> getMyFavorites({
    int page = 1,
    int size = 20,
  }) => guard(() async {
    final response = await _personalizationApi.getMyFavorites(page, size);
    return response.data.items.map((e) => e.toEntity()).toList();
  });

  @override
  Future<Result<bool>> addFavorite(int workspaceId) => guard(() async {
    final response = await _personalizationApi.addFavorite(workspaceId);
    return response.data.isFavorited;
  });

  @override
  Future<Result<bool>> removeFavorite(int workspaceId) => guard(() async {
    final response = await _personalizationApi.removeFavorite(workspaceId);
    return response.data.isFavorited;
  });

  @override
  Future<Result<List<SavedSearchFilter>>> getMySavedSearches() =>
      guard(() async {
        final response = await _personalizationApi.getMySavedSearches();
        return response.data.map((e) => e.toEntity()).toList();
      });

  @override
  Future<Result<SavedSearchFilter>> createSavedSearch({
    required String name,
    required SavedSearchCriteria criteria,
  }) => guard(() async {
    final response = await _personalizationApi.createSavedSearch(
      CreateSavedSearchRequestModel(
        name: name.trim(),
        criteria: SavedSearchCriteriaModel.fromEntity(criteria),
      ),
    );
    return response.data.toEntity();
  });

  @override
  Future<Result<void>> deleteSavedSearch(int id) =>
      guard(() => _personalizationApi.deleteSavedSearch(id));
}
