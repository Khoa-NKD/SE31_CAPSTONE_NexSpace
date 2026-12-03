import 'package:dio/dio.dart';
import 'package:feature_payment/src/data/models/payment_models.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'payment_api.g.dart';

@RestApi()
abstract class PaymentApi {
  factory PaymentApi(Dio dio) = _PaymentApi;

  @POST('/api/v1/customer/bookings/{bookingId}/payments')
  Future<ApiResponse<PaymentCheckoutModel>> createPaymentCheckout(
    @Path('bookingId') int bookingId,
  );

  @GET('/api/v1/customer/bookings/{bookingId}/payment-status')
  Future<ApiResponse<PaymentStatusResponseModel>> getPaymentStatus(
    @Path('bookingId') int bookingId,
  );

  @POST('/api/v1/customer/payments/{orderCode}/cancel')
  Future<void> cancelPayment(
    @Path('orderCode') int orderCode,
    @Query('reason') String reason,
  );

  @GET('/api/v1/public/exchange-rate')
  Future<ApiResponse<ExchangeRateResponseModel>> getExchangeRate();

  @GET('/api/v1/customer/payments')
  Future<ApiResponse<PagedResponse<PaymentTransactionModel>>>
  getPaymentHistory({
    @Query('status') String? status,
    @Query('page') int page = 1,
    @Query('size') int size = 12,
    @Query('sortBy') String sortBy = 'createdAt',
    @Query('sortDir') String sortDir = 'desc',
  });

  @GET('/api/v1/customer/bookings/{bookingId}/receipt')
  Future<ApiResponse<InvoiceResponseModel>> getInvoice(
    @Path('bookingId') int bookingId,
  );
}
