import 'package:feature_booking/src/data/models/booking_enums.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:json_annotation/json_annotation.dart';

part 'booking_response_models.g.dart';

@JsonSerializable(createToJson: false)
class PriceAddonQuoteModel {
  const PriceAddonQuoteModel({
    required this.amenityId,
    required this.name,
    this.hourlyRate = 0,
    this.amount = 0,
  });

  factory PriceAddonQuoteModel.fromJson(Map<String, dynamic> json) =>
      _$PriceAddonQuoteModelFromJson(json);

  final int amenityId;
  final String name;
  final double hourlyRate;
  final double amount;

  PriceAddonQuote toEntity() => PriceAddonQuote(
    amenityId: amenityId,
    name: name,
    hourlyRate: hourlyRate,
    amount: amount,
  );
}

@JsonSerializable(createToJson: false)
class PriceCalculationModel {
  const PriceCalculationModel({
    required this.resourceId,
    required this.resourceName,
    required this.resourceCode,
    this.priceType,
    this.unitPrice = 0,
    this.durationHours = 0,
    this.baseAmount = 0,
    this.surchargeAmount = 0,
    this.addonAmount = 0,
    this.addons = const [],
    this.vatPercent = 0,
    this.taxAmount = 0,
    this.serviceFeeAmount = 0,
    this.discountAmount = 0,
    this.finalPrice = 0,
    this.currency = 'VND',
  });

  factory PriceCalculationModel.fromJson(Map<String, dynamic> json) =>
      _$PriceCalculationModelFromJson(json);

  final int resourceId;
  final String resourceName;
  final String resourceCode;
  @JsonKey(unknownEnumValue: ApiPriceType.unknown)
  final ApiPriceType? priceType;
  final double unitPrice;
  final double durationHours;
  final double baseAmount;
  final double surchargeAmount;
  final double addonAmount;
  final List<PriceAddonQuoteModel> addons;
  final double vatPercent;
  final double taxAmount;
  final double serviceFeeAmount;
  final double discountAmount;
  final double finalPrice;
  final String currency;

  PriceCalculation toEntity() => PriceCalculation(
    resourceId: resourceId,
    resourceName: resourceName,
    resourceCode: resourceCode,
    priceType: mapPriceType(priceType),
    unitPrice: unitPrice,
    durationHours: durationHours,
    baseAmount: baseAmount,
    surchargeAmount: surchargeAmount,
    addonAmount: addonAmount,
    addons: addons.map((e) => e.toEntity()).toList(),
    vatPercent: vatPercent,
    taxAmount: taxAmount,
    serviceFeeAmount: serviceFeeAmount,
    discountAmount: discountAmount,
    finalPrice: finalPrice,
    currency: currency,
  );
}

@JsonSerializable(createToJson: false)
class HoldResourceResponseModel {
  const HoldResourceResponseModel({
    this.bookingId,
    this.bookingCode,
    this.resourceId,
    this.resourceName,
    this.workspaceId,
    this.workspaceName,
    this.startTime,
    this.endTime,
    this.holdExpiresAt,
    this.serverTime,
    this.ttlSeconds = 0,
    this.holdDurationMinutes,
    this.isReused = false,
    this.baseAmount,
    this.addonAmount,
    this.finalPrice,
    this.remainingHoldAttempts,
    this.maxHoldAttempts,
    this.penaltyBlockMinutes,
    this.isBookingSuspended = false,
    this.bookingSuspendedUntil,
  });

  factory HoldResourceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$HoldResourceResponseModelFromJson(json);

  final int? bookingId;
  final String? bookingCode;
  final int? resourceId;
  final String? resourceName;
  final int? workspaceId;
  final String? workspaceName;
  final String? startTime;
  final String? endTime;
  final String? holdExpiresAt;
  final String? serverTime;
  final int ttlSeconds;
  final int? holdDurationMinutes;
  final bool isReused;
  final double? baseAmount;
  final double? addonAmount;
  final double? finalPrice;
  final int? remainingHoldAttempts;
  final int? maxHoldAttempts;
  final int? penaltyBlockMinutes;
  final bool? isBookingSuspended;
  final String? bookingSuspendedUntil;

  HoldResourceResult toEntity() => HoldResourceResult(
    bookingId: bookingId,
    bookingCode: bookingCode,
    resourceId: resourceId,
    resourceName: resourceName,
    workspaceId: workspaceId,
    workspaceName: workspaceName,
    startTime: startTime,
    endTime: endTime,
    holdExpiresAt: holdExpiresAt,
    serverTime: serverTime,
    ttlSeconds: ttlSeconds,
    holdDurationMinutes: holdDurationMinutes,
    isReused: isReused,
    baseAmount: baseAmount,
    addonAmount: addonAmount,
    finalPrice: finalPrice,
    remainingHoldAttempts: remainingHoldAttempts,
    maxHoldAttempts: maxHoldAttempts,
    penaltyBlockMinutes: penaltyBlockMinutes,
    isBookingSuspended: isBookingSuspended ?? false,
    bookingSuspendedUntil: bookingSuspendedUntil,
  );
}
