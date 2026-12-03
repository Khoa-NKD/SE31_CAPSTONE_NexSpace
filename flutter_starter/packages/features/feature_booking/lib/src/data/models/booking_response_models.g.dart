// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_response_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PriceAddonQuoteModel _$PriceAddonQuoteModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PriceAddonQuoteModel', json, ($checkedConvert) {
  final val = PriceAddonQuoteModel(
    amenityId: $checkedConvert('amenityId', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    hourlyRate: $checkedConvert(
      'hourlyRate',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    amount: $checkedConvert('amount', (v) => (v as num?)?.toDouble() ?? 0),
  );
  return val;
});

PriceCalculationModel _$PriceCalculationModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PriceCalculationModel', json, ($checkedConvert) {
  final val = PriceCalculationModel(
    resourceId: $checkedConvert('resourceId', (v) => (v as num).toInt()),
    resourceName: $checkedConvert('resourceName', (v) => v as String),
    resourceCode: $checkedConvert('resourceCode', (v) => v as String),
    priceType: $checkedConvert(
      'priceType',
      (v) => $enumDecodeNullable(
        _$ApiPriceTypeEnumMap,
        v,
        unknownValue: ApiPriceType.unknown,
      ),
    ),
    unitPrice: $checkedConvert(
      'unitPrice',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    durationHours: $checkedConvert(
      'durationHours',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    baseAmount: $checkedConvert(
      'baseAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    surchargeAmount: $checkedConvert(
      'surchargeAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    addonAmount: $checkedConvert(
      'addonAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    addons: $checkedConvert(
      'addons',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => PriceAddonQuoteModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    ),
    vatPercent: $checkedConvert(
      'vatPercent',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    taxAmount: $checkedConvert(
      'taxAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    serviceFeeAmount: $checkedConvert(
      'serviceFeeAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    discountAmount: $checkedConvert(
      'discountAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    finalPrice: $checkedConvert(
      'finalPrice',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    currency: $checkedConvert('currency', (v) => v as String? ?? 'VND'),
  );
  return val;
});

const _$ApiPriceTypeEnumMap = {
  ApiPriceType.hourly: 'HOURLY',
  ApiPriceType.daily: 'DAILY',
  ApiPriceType.monthly: 'MONTHLY',
  ApiPriceType.unknown: 'unknown',
};

HoldResourceResponseModel _$HoldResourceResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('HoldResourceResponseModel', json, ($checkedConvert) {
  final val = HoldResourceResponseModel(
    bookingId: $checkedConvert('bookingId', (v) => (v as num?)?.toInt()),
    bookingCode: $checkedConvert('bookingCode', (v) => v as String?),
    resourceId: $checkedConvert('resourceId', (v) => (v as num?)?.toInt()),
    resourceName: $checkedConvert('resourceName', (v) => v as String?),
    workspaceId: $checkedConvert('workspaceId', (v) => (v as num?)?.toInt()),
    workspaceName: $checkedConvert('workspaceName', (v) => v as String?),
    startTime: $checkedConvert('startTime', (v) => v as String?),
    endTime: $checkedConvert('endTime', (v) => v as String?),
    holdExpiresAt: $checkedConvert('holdExpiresAt', (v) => v as String?),
    serverTime: $checkedConvert('serverTime', (v) => v as String?),
    ttlSeconds: $checkedConvert('ttlSeconds', (v) => (v as num?)?.toInt() ?? 0),
    holdDurationMinutes: $checkedConvert(
      'holdDurationMinutes',
      (v) => (v as num?)?.toInt(),
    ),
    isReused: $checkedConvert('isReused', (v) => v as bool? ?? false),
    baseAmount: $checkedConvert('baseAmount', (v) => (v as num?)?.toDouble()),
    addonAmount: $checkedConvert('addonAmount', (v) => (v as num?)?.toDouble()),
    finalPrice: $checkedConvert('finalPrice', (v) => (v as num?)?.toDouble()),
    remainingHoldAttempts: $checkedConvert(
      'remainingHoldAttempts',
      (v) => (v as num?)?.toInt(),
    ),
    maxHoldAttempts: $checkedConvert(
      'maxHoldAttempts',
      (v) => (v as num?)?.toInt(),
    ),
    penaltyBlockMinutes: $checkedConvert(
      'penaltyBlockMinutes',
      (v) => (v as num?)?.toInt(),
    ),
    isBookingSuspended: $checkedConvert(
      'isBookingSuspended',
      (v) => v as bool? ?? false,
    ),
    bookingSuspendedUntil: $checkedConvert(
      'bookingSuspendedUntil',
      (v) => v as String?,
    ),
  );
  return val;
});
