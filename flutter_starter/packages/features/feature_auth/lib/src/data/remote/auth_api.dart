import 'package:dio/dio.dart';
import 'package:feature_auth/src/data/models/auth_requests.dart';
import 'package:feature_auth/src/data/models/auth_response_model.dart';
import 'package:feature_auth/src/data/models/auth_responses.dart';
import 'package:feature_auth/src/data/models/login_request.dart';
import 'package:feature_auth/src/data/models/user_model.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio) = _AuthApi;

  @POST('/api/auth/login')
  Future<ApiResponse<AuthResponseModel>> login(@Body() LoginRequest body);

  @POST('/api/auth/google')
  Future<ApiResponse<GoogleAuthResponseModel>> loginWithGoogle(
    @Body() GoogleAuthRequest body,
  );

  @POST('/api/auth/register')
  Future<ApiResponse<UserModel>> register(@Body() RegisterRequest body);

  @GET('/api/auth/verification-status')
  Future<ApiResponse<VerificationStatusModel>> checkVerificationStatus(
    @Query('email') String email,
  );

  @POST('/api/auth/verify-email')
  Future<void> verifyEmailDirect(@Body() VerifyEmailRequest body);

  @POST('/api/auth/resend-verification')
  Future<void> resendVerification(@Body() ContactInfoRequest body);

  @POST('/api/auth/forgot-password/initiate')
  Future<void> initiateForgotPassword(@Body() ContactInfoRequest body);

  @GET('/api/auth/forgot-password/verify-token')
  Future<ApiResponse<TokenValidationModel>> verifyResetToken(
    @Query('token') String token,
  );

  @POST('/api/auth/forgot-password/complete')
  Future<void> completeForgotPassword(
    @Body() CompleteForgotPasswordRequest body,
  );

  @GET('/api/auth/me')
  Future<ApiResponse<UserModel>> getMe();

  @GET('/api/auth/heartbeat')
  Future<void> heartbeat();

  @POST('/api/auth/logout')
  Future<void> logout();
}
