import 'package:feature_booking/src/data/models/booking_enums.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:json_annotation/json_annotation.dart';

part 'booking_record_model.g.dart';

@JsonSerializable(createToJson: false)
class BookingResponseModel {
  const BookingResponseModel({
    required this.id,
    required this.bookingCode,
    this.status,
    this.confirmationMode,
    this.holdExpiresAt,
    this.remainingSeconds,
    this.serverTime,
    this.remainingHoldAttempts,
    this.maxHoldAttempts,
    this.isBookingSuspended,
    this.createdAt,
    this.workspaceId,
    this.workspaceName,
    this.workspaceAddress,
    this.workspaceCity,
    this.workspaceDistrict,
    this.resourceId,
    this.resourceCode,
    this.resourceName,
    this.resourceCategory,
    this.floorName,
    this.floorNumber,
    this.zoneName,
    this.startTime,
    this.endTime,
    this.durationHours,
    this.partySize = 1,
    this.priceType,
    this.unitPrice,
    this.baseAmount,
    this.surchargeAmount,
    this.addonAmount,
    this.discountAmount,
    this.taxAmount,
    this.serviceFeeAmount,
    this.finalPrice = 0,
    this.customerName,
    this.customerEmail,
    this.customerPhone,
    this.qrTokenHash,
    this.cancelReason,
    this.cancelSource,
    this.cancelledAt,
    this.refundPercent,
    this.refundAmount,
  });

  factory BookingResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BookingResponseModelFromJson(json);

  final int id;
  final String bookingCode;
  @JsonKey(unknownEnumValue: ApiBookingStatus.unknown)
  final ApiBookingStatus? status;
  @JsonKey(unknownEnumValue: ApiConfirmationMode.unknown)
  final ApiConfirmationMode? confirmationMode;
  final String? holdExpiresAt;
  final int? remainingSeconds;
  final String? serverTime;
  final int? remainingHoldAttempts;
  final int? maxHoldAttempts;
  final bool? isBookingSuspended;
  final String? createdAt;
  final int? workspaceId;
  final String? workspaceName;
  final String? workspaceAddress;
  final String? workspaceCity;
  final String? workspaceDistrict;
  final int? resourceId;
  final String? resourceCode;
  final String? resourceName;
  @JsonKey(unknownEnumValue: ApiSeatCategory.unknown)
  final ApiSeatCategory? resourceCategory;
  final String? floorName;
  final int? floorNumber;
  final String? zoneName;
  final String? startTime;
  final String? endTime;
  final double? durationHours;
  final int partySize;
  @JsonKey(unknownEnumValue: ApiPriceType.unknown)
  final ApiPriceType? priceType;
  final double? unitPrice;
  final double? baseAmount;
  final double? surchargeAmount;
  final double? addonAmount;
  final double? discountAmount;
  final double? taxAmount;
  final double? serviceFeeAmount;
  final double finalPrice;
  final String? customerName;
  final String? customerEmail;
  final String? customerPhone;
  final String? qrTokenHash;
  final String? cancelReason;
  final String? cancelSource;
  final String? cancelledAt;
  final double? refundPercent;
  final double? refundAmount;

  BookingRecord toEntity() => BookingRecord(
    id: id,
    bookingCode: bookingCode,
    status: mapBookingStatus(status),
    confirmationMode: mapBookingConfirmationMode(confirmationMode),
    holdExpiresAt: holdExpiresAt,
    remainingSeconds: remainingSeconds,
    serverTime: serverTime,
    remainingHoldAttempts: remainingHoldAttempts,
    maxHoldAttempts: maxHoldAttempts,
    isBookingSuspended: isBookingSuspended,
    createdAt: createdAt,
    workspaceId: workspaceId,
    workspaceName: workspaceName,
    workspaceAddress: workspaceAddress,
    workspaceCity: workspaceCity,
    workspaceDistrict: workspaceDistrict,
    resourceId: resourceId,
    resourceCode: resourceCode,
    resourceName: resourceName,
    resourceCategory: mapSeatCategory(resourceCategory),
    floorName: floorName,
    floorNumber: floorNumber,
    zoneName: zoneName,
    startTime: startTime,
    endTime: endTime,
    durationHours: durationHours,
    partySize: partySize,
    priceType: mapPriceType(priceType),
    unitPrice: unitPrice,
    baseAmount: baseAmount,
    surchargeAmount: surchargeAmount,
    addonAmount: addonAmount,
    discountAmount: discountAmount,
    taxAmount: taxAmount,
    serviceFeeAmount: serviceFeeAmount,
    finalPrice: finalPrice,
    customerName: customerName,
    customerEmail: customerEmail,
    customerPhone: customerPhone,
    qrTokenHash: qrTokenHash,
    cancelReason: cancelReason,
    cancelSource: cancelSource,
    cancelledAt: cancelledAt,
    refundPercent: refundPercent,
    refundAmount: refundAmount,
  );
}
