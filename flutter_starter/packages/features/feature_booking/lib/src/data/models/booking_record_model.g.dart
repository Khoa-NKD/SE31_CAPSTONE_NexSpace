// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_record_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingResponseModel _$BookingResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BookingResponseModel', json, ($checkedConvert) {
  final val = BookingResponseModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    bookingCode: $checkedConvert('bookingCode', (v) => v as String),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$ApiBookingStatusEnumMap,
        v,
        unknownValue: ApiBookingStatus.unknown,
      ),
    ),
    confirmationMode: $checkedConvert(
      'confirmationMode',
      (v) => $enumDecodeNullable(
        _$ApiConfirmationModeEnumMap,
        v,
        unknownValue: ApiConfirmationMode.unknown,
      ),
    ),
    holdExpiresAt: $checkedConvert('holdExpiresAt', (v) => v as String?),
    remainingSeconds: $checkedConvert(
      'remainingSeconds',
      (v) => (v as num?)?.toInt(),
    ),
    serverTime: $checkedConvert('serverTime', (v) => v as String?),
    remainingHoldAttempts: $checkedConvert(
      'remainingHoldAttempts',
      (v) => (v as num?)?.toInt(),
    ),
    maxHoldAttempts: $checkedConvert(
      'maxHoldAttempts',
      (v) => (v as num?)?.toInt(),
    ),
    isBookingSuspended: $checkedConvert(
      'isBookingSuspended',
      (v) => v as bool?,
    ),
    createdAt: $checkedConvert('createdAt', (v) => v as String?),
    workspaceId: $checkedConvert('workspaceId', (v) => (v as num?)?.toInt()),
    workspaceName: $checkedConvert('workspaceName', (v) => v as String?),
    workspaceAddress: $checkedConvert('workspaceAddress', (v) => v as String?),
    workspaceCity: $checkedConvert('workspaceCity', (v) => v as String?),
    workspaceDistrict: $checkedConvert(
      'workspaceDistrict',
      (v) => v as String?,
    ),
    resourceId: $checkedConvert('resourceId', (v) => (v as num?)?.toInt()),
    resourceCode: $checkedConvert('resourceCode', (v) => v as String?),
    resourceName: $checkedConvert('resourceName', (v) => v as String?),
    resourceCategory: $checkedConvert(
      'resourceCategory',
      (v) => $enumDecodeNullable(
        _$ApiSeatCategoryEnumMap,
        v,
        unknownValue: ApiSeatCategory.unknown,
      ),
    ),
    floorName: $checkedConvert('floorName', (v) => v as String?),
    floorNumber: $checkedConvert('floorNumber', (v) => (v as num?)?.toInt()),
    zoneName: $checkedConvert('zoneName', (v) => v as String?),
    startTime: $checkedConvert('startTime', (v) => v as String?),
    endTime: $checkedConvert('endTime', (v) => v as String?),
    durationHours: $checkedConvert(
      'durationHours',
      (v) => (v as num?)?.toDouble(),
    ),
    partySize: $checkedConvert('partySize', (v) => (v as num?)?.toInt() ?? 1),
    priceType: $checkedConvert(
      'priceType',
      (v) => $enumDecodeNullable(
        _$ApiPriceTypeEnumMap,
        v,
        unknownValue: ApiPriceType.unknown,
      ),
    ),
    unitPrice: $checkedConvert('unitPrice', (v) => (v as num?)?.toDouble()),
    baseAmount: $checkedConvert('baseAmount', (v) => (v as num?)?.toDouble()),
    surchargeAmount: $checkedConvert(
      'surchargeAmount',
      (v) => (v as num?)?.toDouble(),
    ),
    addonAmount: $checkedConvert('addonAmount', (v) => (v as num?)?.toDouble()),
    discountAmount: $checkedConvert(
      'discountAmount',
      (v) => (v as num?)?.toDouble(),
    ),
    taxAmount: $checkedConvert('taxAmount', (v) => (v as num?)?.toDouble()),
    serviceFeeAmount: $checkedConvert(
      'serviceFeeAmount',
      (v) => (v as num?)?.toDouble(),
    ),
    finalPrice: $checkedConvert(
      'finalPrice',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    customerName: $checkedConvert('customerName', (v) => v as String?),
    customerEmail: $checkedConvert('customerEmail', (v) => v as String?),
    customerPhone: $checkedConvert('customerPhone', (v) => v as String?),
    qrTokenHash: $checkedConvert('qrTokenHash', (v) => v as String?),
    cancelReason: $checkedConvert('cancelReason', (v) => v as String?),
    cancelSource: $checkedConvert('cancelSource', (v) => v as String?),
    cancelledAt: $checkedConvert('cancelledAt', (v) => v as String?),
    refundPercent: $checkedConvert(
      'refundPercent',
      (v) => (v as num?)?.toDouble(),
    ),
    refundAmount: $checkedConvert(
      'refundAmount',
      (v) => (v as num?)?.toDouble(),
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

const _$ApiConfirmationModeEnumMap = {
  ApiConfirmationMode.instant: 'INSTANT',
  ApiConfirmationMode.manualApproval: 'MANUAL_APPROVAL',
  ApiConfirmationMode.unknown: 'unknown',
};

const _$ApiSeatCategoryEnumMap = {
  ApiSeatCategory.desk: 'DESK',
  ApiSeatCategory.room: 'ROOM',
  ApiSeatCategory.unknown: 'unknown',
};

const _$ApiPriceTypeEnumMap = {
  ApiPriceType.hourly: 'HOURLY',
  ApiPriceType.daily: 'DAILY',
  ApiPriceType.monthly: 'MONTHLY',
  ApiPriceType.unknown: 'unknown',
};
