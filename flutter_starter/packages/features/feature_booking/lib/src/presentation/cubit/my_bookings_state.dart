import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_bookings_state.freezed.dart';

@freezed
abstract class MyBookingsState with _$MyBookingsState {
  const factory MyBookingsState({
    BookingStatus? statusFilter,
    @Default(<BookingRecord>[]) List<BookingRecord> items,
    @Default(<BankOption>[]) List<BankOption> banks,
    @Default(1) int page,
    @Default(0) int totalElements,
    @Default(false) bool hasNext,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isCancelling,
    String? infoMessage,
    String? errorMessage,
  }) = _MyBookingsState;
}
