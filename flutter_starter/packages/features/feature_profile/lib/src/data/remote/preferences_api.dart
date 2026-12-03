import 'package:dio/dio.dart';
import 'package:feature_profile/src/data/models/preference_models.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'preferences_api.g.dart';

@RestApi()
abstract class PreferencesApi {
  factory PreferencesApi(Dio dio) = _PreferencesApi;

  @GET('/api/customer-preferences/me')
  Future<ApiResponse<CustomerPreferenceModel>> getMyPreferences();

  @PUT('/api/customer-preferences/me')
  Future<ApiResponse<CustomerPreferenceModel>> updateMyPreferences(
    @Body() UpdateCustomerPreferenceRequest body,
  );

  @DELETE('/api/customer-preferences/me')
  Future<void> deleteMyPreferences();
}
