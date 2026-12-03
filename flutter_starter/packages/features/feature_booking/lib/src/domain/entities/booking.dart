import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking.freezed.dart';

enum BookingStatus {
  pendingApproval,
  pendingPayment,
  confirmed,
  checkedIn,
  completed,
  cancelled,
  expired,
  noShow,
}

enum PriceType { hourly, daily, monthly }

enum BookingConfirmationMode { instant, manualApproval }

@freezed
abstract class BookingAddonOption with _$BookingAddonOption {
  const factory BookingAddonOption({
    required int amenityId,
    required String name,
    String? category,
    double? addonPricePerHour,
    @Default(true) bool isComplimentary,
  }) = _BookingAddonOption;
}

@freezed
abstract class PriceAddonQuote with _$PriceAddonQuote {
  const factory PriceAddonQuote({
    required int amenityId,
    required String name,
    required double hourlyRate,
    required double amount,
  }) = _PriceAddonQuote;
}

@freezed
abstract class PriceCalculation with _$PriceCalculation {
  const factory PriceCalculation({
    required int resourceId,
    required String resourceName,
    required String resourceCode,
    @Default(PriceType.hourly) PriceType priceType,
    @Default(0) double unitPrice,
    @Default(0) double durationHours,
    @Default(0) double baseAmount,
    @Default(0) double surchargeAmount,
    @Default(0) double addonAmount,
    @Default(<PriceAddonQuote>[]) List<PriceAddonQuote> addons,
    @Default(0) double vatPercent,
    @Default(0) double taxAmount,
    @Default(0) double serviceFeeAmount,
    @Default(0) double discountAmount,
    @Default(0) double finalPrice,
    @Default('VND') String currency,
  }) = _PriceCalculation;
}

@freezed
abstract class HoldResourceResult with _$HoldResourceResult {
  const factory HoldResourceResult({
    int? bookingId,
    String? bookingCode,
    int? resourceId,
    String? resourceName,
    int? workspaceId,
    String? workspaceName,
    String? startTime,
    String? endTime,
    String? holdExpiresAt,
    String? serverTime,
    @Default(0) int ttlSeconds,
    int? holdDurationMinutes,
    @Default(false) bool isReused,
    double? baseAmount,
    double? addonAmount,
    double? finalPrice,
    int? remainingHoldAttempts,
    int? maxHoldAttempts,
    int? penaltyBlockMinutes,
    @Default(false) bool isBookingSuspended,
    String? bookingSuspendedUntil,
  }) = _HoldResourceResult;
}

@freezed
abstract class BookingRecord with _$BookingRecord {
  const factory BookingRecord({
    required int id,
    required String bookingCode,
    required BookingStatus status,
    @Default(BookingConfirmationMode.instant)
    BookingConfirmationMode confirmationMode,
    String? holdExpiresAt,
    int? remainingSeconds,
    String? serverTime,
    int? remainingHoldAttempts,
    int? maxHoldAttempts,
    bool? isBookingSuspended,
    String? createdAt,
    int? workspaceId,
    String? workspaceName,
    String? workspaceAddress,
    String? workspaceCity,
    String? workspaceDistrict,
    int? resourceId,
    String? resourceCode,
    String? resourceName,
    @Default(SeatCategory.desk) SeatCategory resourceCategory,
    String? floorName,
    int? floorNumber,
    String? zoneName,
    String? startTime,
    String? endTime,
    double? durationHours,
    @Default(1) int partySize,
    @Default(PriceType.hourly) PriceType priceType,
    double? unitPrice,
    double? baseAmount,
    double? surchargeAmount,
    double? addonAmount,
    double? discountAmount,
    double? taxAmount,
    double? serviceFeeAmount,
    @Default(0) double finalPrice,
    String? customerName,
    String? customerEmail,
    String? customerPhone,
    String? qrTokenHash,
    String? cancelReason,
    String? cancelSource,
    String? cancelledAt,
    double? refundPercent,
    double? refundAmount,
  }) = _BookingRecord;
}

@freezed
abstract class CancellationRuleItem with _$CancellationRuleItem {
  const factory CancellationRuleItem({
    required int minHoursBeforeStart,
    required double refundPercent,
    required String label,
  }) = _CancellationRuleItem;
}

@freezed
abstract class CancellationPreview with _$CancellationPreview {
  const factory CancellationPreview({
    required int bookingId,
    required String bookingCode,
    required BookingStatus status,
    String? startTime,
    @Default(0) int hoursBeforeStart,
    @Default(0) double finalPrice,
    @Default(0) double refundPercent,
    @Default(0) double refundAmount,
    @Default(false) bool canCancel,
    String? cancellationPolicyExplanation,
    @Default(<CancellationRuleItem>[]) List<CancellationRuleItem> rules,
  }) = _CancellationPreview;
}
