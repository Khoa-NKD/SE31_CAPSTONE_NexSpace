import 'package:feature_booking/src/data/models/booking_enums.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:json_annotation/json_annotation.dart';

part 'refund_models.g.dart';

@JsonSerializable(createToJson: false)
class WorkspaceAddonItemModel {
  const WorkspaceAddonItemModel({
    required this.amenityId,
    required this.name,
    this.category,
    this.addonPricePerHour,
    this.isComplimentary = true,
  });

  factory WorkspaceAddonItemModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceAddonItemModelFromJson(json);

  final int amenityId;
  final String name;
  final String? category;
  final double? addonPricePerHour;
  final bool isComplimentary;

  BookingAddonOption toEntity() => BookingAddonOption(
    amenityId: amenityId,
    name: name,
    category: category,
    addonPricePerHour: addonPricePerHour,
    isComplimentary: isComplimentary,
  );
}

@JsonSerializable(createToJson: false)
class CancellationRuleItemModel {
  const CancellationRuleItemModel({
    required this.minHoursBeforeStart,
    this.refundPercent = 0,
    this.label = '',
  });

  factory CancellationRuleItemModel.fromJson(Map<String, dynamic> json) =>
      _$CancellationRuleItemModelFromJson(json);

  final int minHoursBeforeStart;
  final double refundPercent;
  final String label;

  CancellationRuleItem toEntity() => CancellationRuleItem(
    minHoursBeforeStart: minHoursBeforeStart,
    refundPercent: refundPercent,
    label: label,
  );
}

@JsonSerializable(createToJson: false)
class CancellationPreviewModel {
  const CancellationPreviewModel({
    required this.bookingId,
    required this.bookingCode,
    this.status,
    this.startTime,
    this.hoursBeforeStart = 0,
    this.finalPrice = 0,
    this.refundPercent = 0,
    this.refundAmount = 0,
    this.canCancel = false,
    this.cancellationPolicyExplanation,
    this.rules = const [],
  });

  factory CancellationPreviewModel.fromJson(Map<String, dynamic> json) =>
      _$CancellationPreviewModelFromJson(json);

  final int bookingId;
  final String bookingCode;
  @JsonKey(unknownEnumValue: ApiBookingStatus.unknown)
  final ApiBookingStatus? status;
  final String? startTime;
  final int hoursBeforeStart;
  final double finalPrice;
  final double refundPercent;
  final double refundAmount;
  final bool canCancel;
  final String? cancellationPolicyExplanation;
  final List<CancellationRuleItemModel> rules;

  CancellationPreview toEntity() => CancellationPreview(
    bookingId: bookingId,
    bookingCode: bookingCode,
    status: mapBookingStatus(status),
    startTime: startTime,
    hoursBeforeStart: hoursBeforeStart,
    finalPrice: finalPrice,
    refundPercent: refundPercent,
    refundAmount: refundAmount,
    canCancel: canCancel,
    cancellationPolicyExplanation: cancellationPolicyExplanation,
    rules: rules.map((e) => e.toEntity()).toList(),
  );
}

@JsonSerializable(createToJson: false)
class BankOptionModel {
  const BankOptionModel({
    required this.name,
    this.code,
    required this.bin,
    this.shortName,
  });

  factory BankOptionModel.fromJson(Map<String, dynamic> json) =>
      _$BankOptionModelFromJson(json);

  final String name;
  final String? code;
  final String bin;
  final String? shortName;

  BankOption toEntity() =>
      BankOption(name: name, code: code, bin: bin, shortName: shortName);
}

@JsonSerializable(createToJson: false)
class RefundRequestModel {
  const RefundRequestModel({
    required this.id,
    required this.bookingId,
    required this.bookingCode,
    this.bookingStatus,
    this.bookingStartTime,
    this.bookingEndTime,
    this.workspaceName,
    this.workspaceAddress,
    this.seatCode,
    this.resourceName,
    this.originalPaidAmount = 0,
    this.requestedAmount = 0,
    this.approvedAmount,
    this.status,
    this.sourceLabel,
    this.reason,
    this.bankName,
    this.bankBin,
    this.bankAccountNumber,
    this.bankAccountName,
    this.needsBankInfo = false,
    this.autoRefundSupportedBank = false,
    this.adminNote,
    this.refundReference,
    this.createdAt,
  });

  factory RefundRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RefundRequestModelFromJson(json);

  final int id;
  final int bookingId;
  final String bookingCode;
  @JsonKey(unknownEnumValue: ApiBookingStatus.unknown)
  final ApiBookingStatus? bookingStatus;
  final String? bookingStartTime;
  final String? bookingEndTime;
  final String? workspaceName;
  final String? workspaceAddress;
  final String? seatCode;
  final String? resourceName;
  final double originalPaidAmount;
  final double requestedAmount;
  final double? approvedAmount;
  @JsonKey(unknownEnumValue: ApiRefundStatus.unknown)
  final ApiRefundStatus? status;
  final String? sourceLabel;
  final String? reason;
  final String? bankName;
  final String? bankBin;
  final String? bankAccountNumber;
  final String? bankAccountName;
  final bool needsBankInfo;
  final bool autoRefundSupportedBank;
  final String? adminNote;
  final String? refundReference;
  final String? createdAt;

  RefundRequestRecord toEntity() => RefundRequestRecord(
    id: id,
    bookingId: bookingId,
    bookingCode: bookingCode,
    bookingStatus: bookingStatus == null
        ? null
        : mapBookingStatus(bookingStatus),
    bookingStartTime: bookingStartTime,
    bookingEndTime: bookingEndTime,
    workspaceName: workspaceName,
    workspaceAddress: workspaceAddress,
    seatCode: seatCode,
    resourceName: resourceName,
    originalPaidAmount: originalPaidAmount,
    requestedAmount: requestedAmount,
    approvedAmount: approvedAmount,
    status: mapRefundStatus(status),
    sourceLabel: sourceLabel,
    reason: reason,
    bankName: bankName,
    bankBin: bankBin,
    bankAccountNumber: bankAccountNumber,
    bankAccountName: bankAccountName,
    needsBankInfo: needsBankInfo,
    autoRefundSupportedBank: autoRefundSupportedBank,
    adminNote: adminNote,
    refundReference: refundReference,
    createdAt: createdAt,
  );
}

@JsonSerializable(createFactory: false)
class UpdateRefundBankInfoRequestModel {
  const UpdateRefundBankInfoRequestModel({
    required this.bankName,
    required this.bankBin,
    required this.bankAccountNumber,
    required this.bankAccountName,
  });

  final String bankName;
  final String bankBin;
  final String bankAccountNumber;
  final String bankAccountName;

  Map<String, dynamic> toJson() =>
      _$UpdateRefundBankInfoRequestModelToJson(this);
}

@JsonSerializable(createFactory: false, includeIfNull: false)
class CreateRefundComplaintRequestModel {
  const CreateRefundComplaintRequestModel({
    required this.bookingId,
    required this.reason,
    this.bankName,
    this.bankBin,
    this.bankAccountNumber,
    this.bankAccountName,
  });

  final int bookingId;
  final String reason;
  final String? bankName;
  final String? bankBin;
  final String? bankAccountNumber;
  final String? bankAccountName;

  Map<String, dynamic> toJson() =>
      _$CreateRefundComplaintRequestModelToJson(this);
}
