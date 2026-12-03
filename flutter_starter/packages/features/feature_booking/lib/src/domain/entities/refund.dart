import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'refund.freezed.dart';

enum RefundStatus { pending, approved, rejected, processed, failed }

@freezed
abstract class BankOption with _$BankOption {
  const factory BankOption({
    required String name,
    String? code,
    required String bin,
    String? shortName,
  }) = _BankOption;
}

@freezed
abstract class RefundRequestRecord with _$RefundRequestRecord {
  const factory RefundRequestRecord({
    required int id,
    required int bookingId,
    required String bookingCode,
    BookingStatus? bookingStatus,
    String? bookingStartTime,
    String? bookingEndTime,
    String? workspaceName,
    String? workspaceAddress,
    String? seatCode,
    String? resourceName,
    @Default(0) double originalPaidAmount,
    @Default(0) double requestedAmount,
    double? approvedAmount,
    required RefundStatus status,
    String? sourceLabel,
    String? reason,
    String? bankName,
    String? bankBin,
    String? bankAccountNumber,
    String? bankAccountName,
    @Default(false) bool needsBankInfo,
    @Default(false) bool autoRefundSupportedBank,
    String? adminNote,
    String? refundReference,
    String? createdAt,
  }) = _RefundRequestRecord;
}
