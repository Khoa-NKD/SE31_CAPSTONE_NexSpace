import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_review_state.freezed.dart';

@freezed
abstract class BookingReviewState with _$BookingReviewState {
  const factory BookingReviewState({
    int? workspaceId,
    int? resourceId,
    required String startTime,
    required String endTime,
    @Default(PriceType.hourly) PriceType priceType,
    @Default(1) int partySize,
    @Default('') String notes,
    @Default(<BookingAddonOption>[]) List<BookingAddonOption> availableAddons,
    @Default(<int>[]) List<int> selectedAmenityIds,
    PriceCalculation? priceCalculation,
    HoldResourceResult? activeHold,
    BookingRecord? createdBooking,
    @Default(0) int remainingSeconds,
    @Default(false) bool holdExpired,
    @Default(false) bool isLoading,
    @Default(false) bool isHolding,
    @Default(false) bool isSubmitting,
    @Default(false) bool isConflict,
    String? errorMessage,
    String? infoMessage,
  }) = _BookingReviewState;
}
