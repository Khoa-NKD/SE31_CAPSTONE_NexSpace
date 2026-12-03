import 'package:dio/dio.dart';
import 'package:feature_booking/src/data/models/booking_record_model.dart';
import 'package:feature_booking/src/data/models/booking_request_models.dart';
import 'package:feature_booking/src/data/models/booking_response_models.dart';
import 'package:feature_booking/src/data/models/refund_models.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'booking_api.g.dart';

@RestApi()
abstract class BookingApi {
  factory BookingApi(Dio dio) = _BookingApi;

  @POST('/api/v1/bookings/calculate-price')
  Future<ApiResponse<PriceCalculationModel>> calculatePrice(
    @Body() CalculatePriceRequestModel body,
  );

  @GET('/api/v1/bookings/hold/quota')
  Future<ApiResponse<HoldResourceResponseModel>> getHoldQuota();

  @POST('/api/v1/bookings/hold')
  Future<ApiResponse<HoldResourceResponseModel>> holdResource(
    @Body() HoldResourceRequestModel body,
  );

  @POST('/api/v1/bookings/{id}/release-hold')
  Future<ApiResponse<HoldResourceResponseModel>> releaseHold(
    @Path('id') int bookingId,
  );

  @POST('/api/v1/bookings')
  Future<ApiResponse<BookingResponseModel>> createBooking(
    @Body() CreateBookingRequestModel body,
  );

  @PATCH('/api/v1/bookings/{id}/addons')
  Future<ApiResponse<BookingResponseModel>> updateAddons(
    @Path('id') int bookingId,
    @Body() BookingAddonRequestModel body,
  );

  @GET('/api/v1/bookings/my')
  Future<ApiResponse<PagedResponse<BookingResponseModel>>> getMyBookings(
    @Query('status') String? status,
    @Query('page') int page,
    @Query('size') int size,
  );

  @GET('/api/v1/bookings/{id}')
  Future<ApiResponse<BookingResponseModel>> getBookingById(
    @Path('id') int bookingId,
  );

  @GET('/api/v1/bookings/code/{bookingCode}')
  Future<ApiResponse<BookingResponseModel>> getBookingByCode(
    @Path('bookingCode') String bookingCode,
  );

  @GET('/api/v1/bookings/{id}/cancellation-preview')
  Future<ApiResponse<CancellationPreviewModel>> getCancellationPreview(
    @Path('id') int bookingId,
  );

  @POST('/api/v1/bookings/{id}/cancel')
  Future<ApiResponse<BookingResponseModel>> cancelBooking(
    @Path('id') int bookingId,
    @Body() CancelBookingRequestModel body,
  );
}
