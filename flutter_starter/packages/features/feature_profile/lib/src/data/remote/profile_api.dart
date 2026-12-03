import 'package:dio/dio.dart';
import 'package:feature_profile/src/data/models/profile_requests.dart';
import 'package:feature_profile/src/data/models/profile_user_model.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_api.g.dart';

@RestApi()
abstract class ProfileApi {
  factory ProfileApi(Dio dio) = _ProfileApi;

  @GET('/api/users/me')
  Future<ApiResponse<ProfileUserModel>> getProfile();

  @PUT('/api/users/me')
  Future<ApiResponse<ProfileUserModel>> updateProfile(
    @Body() UpdateProfileRequest body,
  );

  @MultiPart()
  @PUT('/api/users/me/avatar')
  Future<ApiResponse<ProfileUserModel>> uploadAvatar(
    @Part(name: 'file') MultipartFile file,
  );

  @PUT('/api/users/me/avatar')
  Future<ApiResponse<ProfileUserModel>> updateAvatarUrl(
    @Body() UpdateAvatarRequest body,
  );

  @DELETE('/api/users/me/avatar')
  Future<ApiResponse<ProfileUserModel>> deleteAvatar();

  @DELETE('/api/users/me')
  Future<void> deleteAccount(@Body() DeleteAccountRequest body);

  @POST('/api/auth/change-password')
  Future<void> changePassword(@Body() ChangePasswordRequest body);
}
