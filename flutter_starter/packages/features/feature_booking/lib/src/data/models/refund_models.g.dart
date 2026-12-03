// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refund_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkspaceAddonItemModel _$WorkspaceAddonItemModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceAddonItemModel', json, ($checkedConvert) {
  final val = WorkspaceAddonItemModel(
    amenityId: $checkedConvert('amenityId', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    category: $checkedConvert('category', (v) => v as String?),
    addonPricePerHour: $checkedConvert(
      'addonPricePerHour',
      (v) => (v as num?)?.toDouble(),
    ),
    isComplimentary: $checkedConvert(
      'isComplimentary',
      (v) => v as bool? ?? true,
    ),
  );
  return val;
});

CancellationRuleItemModel _$CancellationRuleItemModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CancellationRuleItemModel', json, ($checkedConvert) {
  final val = CancellationRuleItemModel(
    minHoursBeforeStart: $checkedConvert(
      'minHoursBeforeStart',
      (v) => (v as num).toInt(),
    ),
    refundPercent: $checkedConvert(
      'refundPercent',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    label: $checkedConvert('label', (v) => v as String? ?? ''),
  );
  return val;
});

CancellationPreviewModel _$CancellationPreviewModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CancellationPreviewModel', json, ($checkedConvert) {
  final val = CancellationPreviewModel(
    bookingId: $checkedConvert('bookingId', (v) => (v as num).toInt()),
    bookingCode: $checkedConvert('bookingCode', (v) => v as String),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$ApiBookingStatusEnumMap,
        v,
        unknownValue: ApiBookingStatus.unknown,
      ),
    ),
    startTime: $checkedConvert('startTime', (v) => v as String?),
    hoursBeforeStart: $checkedConvert(
      'hoursBeforeStart',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    finalPrice: $checkedConvert(
      'finalPrice',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    refundPercent: $checkedConvert(
      'refundPercent',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    refundAmount: $checkedConvert(
      'refundAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    canCancel: $checkedConvert('canCancel', (v) => v as bool? ?? false),
    cancellationPolicyExplanation: $checkedConvert(
      'cancellationPolicyExplanation',
      (v) => v as String?,
    ),
    rules: $checkedConvert(
      'rules',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => CancellationRuleItemModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
    ),
  );
  return val;
});

const _$ApiBookingStatusEnumMap = {
  ApiBookingStatus.pendingApproval: 'PENDING_APPROVAL',
  ApiBookingStatus.pendingPayment: 'PENDING_PAYMENT',
  ApiBookingStatus.confirmed: 'CONFIRMED',
  ApiBookingStatus.checkedIn: 'CHECKED_IN',
  ApiBookingStatus.completed: 'COMPLETED',
  ApiBookingStatus.cancelled: 'CANCELLED',
  ApiBookingStatus.expired: 'EXPIRED',
  ApiBookingStatus.noShow: 'NO_SHOW',
  ApiBookingStatus.unknown: 'unknown',
};

BankOptionModel _$BankOptionModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BankOptionModel', json, ($checkedConvert) {
      final val = BankOptionModel(
        name: $checkedConvert('name', (v) => v as String),
        code: $checkedConvert('code', (v) => v as String?),
        bin: $checkedConvert('bin', (v) => v as String),
        shortName: $checkedConvert('shortName', (v) => v as String?),
      );
      return val;
    });

RefundRequestModel _$RefundRequestModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RefundRequestModel', json, ($checkedConvert) {
  final val = RefundRequestModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    bookingId: $checkedConvert('bookingId', (v) => (v as num).toInt()),
    bookingCode: $checkedConvert('bookingCode', (v) => v as String),
    bookingStatus: $checkedConvert(
      'bookingStatus',
      (v) => $enumDecodeNullable(
        _$ApiBookingStatusEnumMap,
        v,
        unknownValue: ApiBookingStatus.unknown,
      ),
    ),
    bookingStartTime: $checkedConvert('bookingStartTime', (v) => v as String?),
    bookingEndTime: $checkedConvert('bookingEndTime', (v) => v as String?),
    workspaceName: $checkedConvert('workspaceName', (v) => v as String?),
    workspaceAddress: $checkedConvert('workspaceAddress', (v) => v as String?),
    seatCode: $checkedConvert('seatCode', (v) => v as String?),
    resourceName: $checkedConvert('resourceName', (v) => v as String?),
    originalPaidAmount: $checkedConvert(
      'originalPaidAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    requestedAmount: $checkedConvert(
      'requestedAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    approvedAmount: $checkedConvert(
      'approvedAmount',
      (v) => (v as num?)?.toDouble(),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$ApiRefundStatusEnumMap,
        v,
        unknownValue: ApiRefundStatus.unknown,
      ),
    ),
    sourceLabel: $checkedConvert('sourceLabel', (v) => v as String?),
    reason: $checkedConvert('reason', (v) => v as String?),
    bankName: $checkedConvert('bankName', (v) => v as String?),
    bankBin: $checkedConvert('bankBin', (v) => v as String?),
    bankAccountNumber: $checkedConvert(
      'bankAccountNumber',
      (v) => v as String?,
    ),
    bankAccountName: $checkedConvert('bankAccountName', (v) => v as String?),
    needsBankInfo: $checkedConvert('needsBankInfo', (v) => v as bool? ?? false),
    autoRefundSupportedBank: $checkedConvert(
      'autoRefundSupportedBank',
      (v) => v as bool? ?? false,
    ),
    adminNote: $checkedConvert('adminNote', (v) => v as String?),
    refundReference: $checkedConvert('refundReference', (v) => v as String?),
    createdAt: $checkedConvert('createdAt', (v) => v as String?),
  );
  return val;
});

const _$ApiRefundStatusEnumMap = {
  ApiRefundStatus.pending: 'PENDING',
  ApiRefundStatus.approved: 'APPROVED',
  ApiRefundStatus.rejected: 'REJECTED',
  ApiRefundStatus.processed: 'PROCESSED',
  ApiRefundStatus.failed: 'FAILED',
  ApiRefundStatus.unknown: 'unknown',
};

Map<String, dynamic> _$UpdateRefundBankInfoRequestModelToJson(
  UpdateRefundBankInfoRequestModel instance,
) => <String, dynamic>{
  'bankName': instance.bankName,
  'bankBin': instance.bankBin,
  'bankAccountNumber': instance.bankAccountNumber,
  'bankAccountName': instance.bankAccountName,
};

Map<String, dynamic> _$CreateRefundComplaintRequestModelToJson(
  CreateRefundComplaintRequestModel instance,
) => <String, dynamic>{
  'bookingId': instance.bookingId,
  'reason': instance.reason,
  'bankName': ?instance.bankName,
  'bankBin': ?instance.bankBin,
  'bankAccountNumber': ?instance.bankAccountNumber,
  'bankAccountName': ?instance.bankAccountName,
};
