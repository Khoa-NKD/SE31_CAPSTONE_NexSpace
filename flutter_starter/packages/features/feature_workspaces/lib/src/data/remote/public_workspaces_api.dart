import 'package:dio/dio.dart';
import 'package:feature_workspaces/src/data/models/search_personalization_models.dart';
import 'package:feature_workspaces/src/data/models/workspace_detail_models.dart';
import 'package:feature_workspaces/src/data/models/workspace_dto_models.dart';
import 'package:feature_workspaces/src/data/models/workspace_resource_models.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'public_workspaces_api.g.dart';

@RestApi()
abstract class PublicWorkspacesApi {
  factory PublicWorkspacesApi(Dio dio) = _PublicWorkspacesApi;

  @GET('/api/v1/public/workspaces/featured')
  Future<ApiResponse<List<WorkspaceDtoModel>>> getFeaturedWorkspaces();

  @GET('/api/v1/public/workspaces')
  Future<ApiResponse<PagedResponse<WorkspaceDtoModel>>> searchWorkspaces(
    @Queries() Map<String, dynamic> queries,
  );

  @GET('/api/v1/public/workspaces/nearby')
  Future<ApiResponse<PagedResponse<WorkspaceDtoModel>>> getNearbyWorkspaces(
    @Query('lat') double lat,
    @Query('lng') double lng,
    @Query('radiusKm') double radiusKm,
    @Query('page') int page,
    @Query('size') int size,
  );

  @GET('/api/v1/public/workspaces/suggestions')
  Future<ApiResponse<WorkspaceSuggestionsResponseModel>> getSearchSuggestions(
    @Query('query') String query,
  );

  @GET('/api/v1/public/workspaces/search-calendar')
  Future<ApiResponse<SearchCalendarModel>> getSearchCalendar(
    @Queries() Map<String, dynamic> queries,
  );

  @GET('/api/amenities')
  Future<ApiResponse<List<AmenityResponseModel>>> getAmenityCatalog();

  @GET('/api/v1/public/workspaces/{id}')
  Future<ApiResponse<WorkspaceDetailDtoModel>> getWorkspaceDetail(
    @Path('id') int id,
  );

  @GET('/api/workspaces/{id}/media')
  Future<ApiResponse<List<WorkspaceMediaModel>>> getWorkspaceMedia(
    @Path('id') int id,
  );

  @GET('/api/workspaces/{id}/amenities')
  Future<ApiResponse<List<WorkspaceAmenityModel>>> getWorkspaceAmenities(
    @Path('id') int id,
  );

  @GET('/api/v1/public/workspaces/{id}/operating-hours')
  Future<ApiResponse<List<WorkspaceOperatingHourModel>>>
  getWorkspaceOperatingHours(@Path('id') int id);

  @GET('/api/v1/public/workspaces/{id}/floor-maps')
  Future<ApiResponse<List<FloorViewModel>>> getWorkspaceFloorMaps(
    @Path('id') int id,
  );

  @GET('/api/v1/public/workspaces/{id}/reviews')
  Future<ApiResponse<ReviewSummaryResponseModel>> getWorkspaceReviews(
    @Path('id') int id,
    @Query('resourceId') int? resourceId,
  );

  @POST('/api/v1/public/workspaces/{workspaceId}/reviews/{reviewId}/helpful')
  Future<ApiResponse<bool>> toggleReviewHelpful(
    @Path('workspaceId') int workspaceId,
    @Path('reviewId') int reviewId,
  );
}
