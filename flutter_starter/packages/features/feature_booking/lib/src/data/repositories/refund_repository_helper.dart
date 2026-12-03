import 'package:core/core.dart';
import 'package:feature_booking/src/data/models/booking_enums.dart';
import 'package:feature_booking/src/data/models/refund_models.dart';
import 'package:feature_booking/src/data/remote/refund_api.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:network/network.dart';

class RefundRepositoryHelper {
  const RefundRepositoryHelper(this._refundApi);

  final RefundApi _refundApi;

  Future<Result<List<BankOption>>> getBankCatalog() => guard(() async {
    final res = await _refundApi.getBankCatalog();
    return res.data.map((e) => e.toEntity()).toList();
  });

  Future<Result<RefundPage>> getMyRefunds({
    RefundStatus? status,
    int page = 1,
    int size = 12,
  }) => guard(() async {
    final res = await _refundApi.getMyRefunds(
      status == null ? null : refundStatusToQuery(status),
      page,
      size,
    );
    final paged = res.data;
    return RefundPage(
      items: paged.items.map((e) => e.toEntity()).toList(),
      page: paged.currentPage,
      totalElements: paged.total,
      hasNext: paged.hasNext,
    );
  });

  Future<Result<RefundRequestRecord>> updateRefundBankInfo({
    required int refundId,
    required String bankName,
    required String bankBin,
    required String bankAccountNumber,
    required String bankAccountName,
  }) => guard(() async {
    final res = await _refundApi.updateRefundBankInfo(
      refundId,
      UpdateRefundBankInfoRequestModel(
        bankName: bankName,
        bankBin: bankBin,
        bankAccountNumber: bankAccountNumber,
        bankAccountName: bankAccountName,
      ),
    );
    return res.data.toEntity();
  });

  Future<Result<RefundRequestRecord>> createRefundComplaint({
    required int bookingId,
    required String reason,
    String? bankName,
    String? bankBin,
    String? bankAccountNumber,
    String? bankAccountName,
  }) => guard(() async {
    final res = await _refundApi.createRefundComplaint(
      CreateRefundComplaintRequestModel(
        bookingId: bookingId,
        reason: reason,
        bankName: bankName,
        bankBin: bankBin,
        bankAccountNumber: bankAccountNumber,
        bankAccountName: bankAccountName,
      ),
    );
    return res.data.toEntity();
  });
}
