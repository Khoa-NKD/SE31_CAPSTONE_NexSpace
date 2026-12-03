import 'package:dio/dio.dart';
import 'package:feature_booking/src/data/models/floor_map_models.dart';
import 'package:feature_booking/src/data/models/refund_models.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'public_floor_availability_api.g.dart';

@RestApi()
abstract class PublicFloorAvailabilityApi {
  factory PublicFloorAvailabilityApi(Dio dio) = _PublicFloorAvailabilityApi;

  @GET('/api/v1/public/workspaces/{workspaceId}/floor-maps')
  Future<ApiResponse<List<FloorPlanViewModel>>> getFloorMaps(
    @Path('workspaceId') int workspaceId,
  );

  @GET('/api/v1/public/workspaces/{workspaceId}/resources/{resourceId}')
  Future<ApiResponse<PublicResourceDetailModel>> getResourceDetail(
    @Path('workspaceId') int workspaceId,
    @Path('resourceId') int resourceId,
  );

  @GET('/api/v1/public/workspaces/{workspaceId}/availability')
  Future<ApiResponse<List<ResourceAvailabilityModel>>> getAvailability(
    @Path('workspaceId') int workspaceId,
    @Query('startTime') String startTime,
    @Query('endTime') String endTime,
    @Query('floorId') int? floorId,
  );

  @GET('/api/workspaces/{workspaceId}/amenities')
  Future<ApiResponse<List<WorkspaceAddonItemModel>>> getWorkspaceAddons(
    @Path('workspaceId') int workspaceId,
  );
}
