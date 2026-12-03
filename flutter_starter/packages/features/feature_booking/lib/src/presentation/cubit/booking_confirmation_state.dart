import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_confirmation_state.freezed.dart';

@freezed
abstract class BookingConfirmationState with _$BookingConfirmationState {
  const factory BookingConfirmationState({
    BookingRecord? booking,
    CancellationPreview? cancellationPreview,
    @Default(<BankOption>[]) List<BankOption> banks,
    @Default(false) bool isLoading,
    @Default(false) bool isCancelling,
    String? infoMessage,
    String? errorMessage,
  }) = _BookingConfirmationState;
}
