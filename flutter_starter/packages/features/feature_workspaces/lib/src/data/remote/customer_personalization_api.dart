import 'package:dio/dio.dart';
import 'package:feature_workspaces/src/data/models/personalization_models.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'customer_personalization_api.g.dart';

@RestApi()
abstract class CustomerPersonalizationApi {
  factory CustomerPersonalizationApi(Dio dio) = _CustomerPersonalizationApi;

  @GET('/api/v1/customer/favorites')
  Future<ApiResponse<PagedResponse<FavoriteWorkspaceModel>>> getMyFavorites(
    @Query('page') int page,
    @Query('size') int size,
  );

  @GET('/api/v1/customer/favorites/ids')
  Future<ApiResponse<List<int>>> getMyFavoriteIds();

  @PUT('/api/v1/customer/favorites/{workspaceId}')
  Future<ApiResponse<FavoriteToggleResponseModel>> addFavorite(
    @Path('workspaceId') int workspaceId,
  );

  @DELETE('/api/v1/customer/favorites/{workspaceId}')
  Future<ApiResponse<FavoriteToggleResponseModel>> removeFavorite(
    @Path('workspaceId') int workspaceId,
  );

  @GET('/api/customer/saved-searches')
  Future<ApiResponse<List<SavedSearchFilterModel>>> getMySavedSearches();

  @POST('/api/customer/saved-searches')
  Future<ApiResponse<SavedSearchFilterModel>> createSavedSearch(
    @Body() CreateSavedSearchRequestModel body,
  );

  @DELETE('/api/customer/saved-searches/{id}')
  Future<void> deleteSavedSearch(@Path('id') int id);

  @GET('/api/customer-preferences/me')
  Future<ApiResponse<PersonalPreferenceSummaryModel>> getPersonalPreferences();
}
