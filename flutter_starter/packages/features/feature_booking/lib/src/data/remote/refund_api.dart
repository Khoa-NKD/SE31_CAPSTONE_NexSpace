import 'package:dio/dio.dart';
import 'package:feature_booking/src/data/models/refund_models.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'refund_api.g.dart';

@RestApi()
abstract class RefundApi {
  factory RefundApi(Dio dio) = _RefundApi;

  @GET('/api/public/banks')
  Future<ApiResponse<List<BankOptionModel>>> getBankCatalog();

  @GET('/api/v1/customer/refunds')
  Future<ApiResponse<PagedResponse<RefundRequestModel>>> getMyRefunds(
    @Query('status') String? status,
    @Query('page') int page,
    @Query('size') int size,
  );

  @PATCH('/api/v1/customer/refunds/{refundId}/bank-info')
  Future<ApiResponse<RefundRequestModel>> updateRefundBankInfo(
    @Path('refundId') int refundId,
    @Body() UpdateRefundBankInfoRequestModel body,
  );

  @POST('/api/v1/customer/refunds/complaint')
  Future<ApiResponse<RefundRequestModel>> createRefundComplaint(
    @Body() CreateRefundComplaintRequestModel body,
  );
}
