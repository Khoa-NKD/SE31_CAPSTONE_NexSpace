import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:json_annotation/json_annotation.dart';

enum ApiAvailabilityState {
  @JsonValue('AVAILABLE')
  available,
  @JsonValue('LOCKED')
  locked,
  @JsonValue('HOLDING')
  holding,
  @JsonValue('BOOKED')
  booked,
  @JsonValue('DISABLED')
  disabled,
  @JsonValue('MAINTENANCE')
  maintenance,
  unknown,
}

enum ApiSeatCategory {
  @JsonValue('DESK')
  desk,
  @JsonValue('ROOM')
  room,
  unknown,
}

enum ApiBookingStatus {
  @JsonValue('PENDING_APPROVAL')
  pendingApproval,
  @JsonValue('PENDING_PAYMENT')
  pendingPayment,
  @JsonValue('CONFIRMED')
  confirmed,
  @JsonValue('CHECKED_IN')
  checkedIn,
  @JsonValue('COMPLETED')
  completed,
  @JsonValue('CANCELLED')
  cancelled,
  @JsonValue('EXPIRED')
  expired,
  @JsonValue('NO_SHOW')
  noShow,
  unknown,
}

enum ApiPriceType {
  @JsonValue('HOURLY')
  hourly,
  @JsonValue('DAILY')
  daily,
  @JsonValue('MONTHLY')
  monthly,
  unknown,
}

enum ApiConfirmationMode {
  @JsonValue('INSTANT')
  instant,
  @JsonValue('MANUAL_APPROVAL')
  manualApproval,
  unknown,
}

enum ApiRefundStatus {
  @JsonValue('PENDING')
  pending,
  @JsonValue('APPROVED')
  approved,
  @JsonValue('REJECTED')
  rejected,
  @JsonValue('PROCESSED')
  processed,
  @JsonValue('FAILED')
  failed,
  unknown,
}

AvailabilityStatus mapAvailabilityState(ApiAvailabilityState? raw) =>
    switch (raw) {
      ApiAvailabilityState.locked => AvailabilityStatus.locked,
      ApiAvailabilityState.holding => AvailabilityStatus.holding,
      ApiAvailabilityState.booked => AvailabilityStatus.booked,
      ApiAvailabilityState.disabled => AvailabilityStatus.disabled,
      ApiAvailabilityState.maintenance => AvailabilityStatus.maintenance,
      ApiAvailabilityState.available ||
      ApiAvailabilityState.unknown ||
      null => AvailabilityStatus.available,
    };

SeatCategory mapSeatCategory(ApiSeatCategory? raw) => switch (raw) {
  ApiSeatCategory.room => SeatCategory.room,
  ApiSeatCategory.desk || ApiSeatCategory.unknown || null => SeatCategory.desk,
};

BookingStatus mapBookingStatus(ApiBookingStatus? raw) => switch (raw) {
  ApiBookingStatus.pendingApproval => BookingStatus.pendingApproval,
  ApiBookingStatus.pendingPayment => BookingStatus.pendingPayment,
  ApiBookingStatus.confirmed => BookingStatus.confirmed,
  ApiBookingStatus.checkedIn => BookingStatus.checkedIn,
  ApiBookingStatus.completed => BookingStatus.completed,
  ApiBookingStatus.cancelled => BookingStatus.cancelled,
  ApiBookingStatus.expired => BookingStatus.expired,
  ApiBookingStatus.noShow => BookingStatus.noShow,
  ApiBookingStatus.unknown || null => BookingStatus.pendingPayment,
};

String bookingStatusToQuery(BookingStatus status) => switch (status) {
  BookingStatus.pendingApproval => 'PENDING_APPROVAL',
  BookingStatus.pendingPayment => 'PENDING_PAYMENT',
  BookingStatus.confirmed => 'CONFIRMED',
  BookingStatus.checkedIn => 'CHECKED_IN',
  BookingStatus.completed => 'COMPLETED',
  BookingStatus.cancelled => 'CANCELLED',
  BookingStatus.expired => 'EXPIRED',
  BookingStatus.noShow => 'NO_SHOW',
};

PriceType mapPriceType(ApiPriceType? raw) => switch (raw) {
  ApiPriceType.daily => PriceType.daily,
  ApiPriceType.monthly => PriceType.monthly,
  ApiPriceType.hourly || ApiPriceType.unknown || null => PriceType.hourly,
};

String priceTypeToWire(PriceType type) => switch (type) {
  PriceType.hourly => 'HOURLY',
  PriceType.daily => 'DAILY',
  PriceType.monthly => 'MONTHLY',
};

BookingConfirmationMode mapBookingConfirmationMode(ApiConfirmationMode? raw) =>
    switch (raw) {
      ApiConfirmationMode.manualApproval =>
        BookingConfirmationMode.manualApproval,
      ApiConfirmationMode.instant ||
      ApiConfirmationMode.unknown ||
      null => BookingConfirmationMode.instant,
    };

RefundStatus mapRefundStatus(ApiRefundStatus? raw) => switch (raw) {
  ApiRefundStatus.approved => RefundStatus.approved,
  ApiRefundStatus.rejected => RefundStatus.rejected,
  ApiRefundStatus.processed => RefundStatus.processed,
  ApiRefundStatus.failed => RefundStatus.failed,
  ApiRefundStatus.pending ||
  ApiRefundStatus.unknown ||
  null => RefundStatus.pending,
};

String refundStatusToQuery(RefundStatus status) => switch (status) {
  RefundStatus.pending => 'PENDING',
  RefundStatus.approved => 'APPROVED',
  RefundStatus.rejected => 'REJECTED',
  RefundStatus.processed => 'PROCESSED',
  RefundStatus.failed => 'FAILED',
};
