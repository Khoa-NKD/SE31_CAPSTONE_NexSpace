import 'package:core/core.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:feature_booking/src/presentation/cubit/booking_confirmation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingConfirmationCubit extends Cubit<BookingConfirmationState> {
  BookingConfirmationCubit(this._repository)
    : super(const BookingConfirmationState());

  final BookingRepository _repository;

  Future<void> load({int? bookingId, String? bookingCode}) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final res = bookingId != null
        ? await _repository.getBookingById(bookingId)
        : (bookingCode != null && bookingCode.isNotEmpty
              ? await _repository.getBookingByCode(bookingCode)
              : const Err<BookingRecord>(
                  ServerFailure('Thiếu mã đơn đặt chỗ'),
                ));
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(state.copyWith(isLoading: false, booking: value));
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<CancellationPreview?> loadCancellationPreview() async {
    final booking = state.booking;
    if (booking == null) return null;
    final results = await Future.wait([
      _repository.getCancellationPreview(booking.id),
      if (state.banks.isEmpty) _repository.getBankCatalog(),
    ]);
    if (isClosed) return null;

    final previewRes = results[0] as Result<CancellationPreview>;
    final banks = results.length > 1
        ? switch (results[1] as Result<List<BankOption>>) {
            Ok(:final value) => value,
            Err() => state.banks,
          }
        : state.banks;

    switch (previewRes) {
      case Ok(:final value):
        emit(state.copyWith(cancellationPreview: value, banks: banks));
        return value;
      case Err(:final failure):
        emit(state.copyWith(errorMessage: failure.message, banks: banks));
        return null;
    }
  }

  Future<bool> cancelBooking({
    String? reason,
    String? bankName,
    String? bankBin,
    String? bankAccountNumber,
    String? bankAccountName,
  }) async {
    final booking = state.booking;
    if (booking == null) return false;
    emit(state.copyWith(isCancelling: true, errorMessage: null));
    final res = await _repository.cancelBooking(
      bookingId: booking.id,
      reason: reason,
      bankName: bankName,
      bankBin: bankBin,
      bankAccountNumber: bankAccountNumber,
      bankAccountName: bankAccountName,
    );
    if (isClosed) return false;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(
            isCancelling: false,
            booking: value,
            infoMessage: 'Đã huỷ đơn đặt chỗ và giải phóng chỗ ngồi.',
          ),
        );
        return true;
      case Err(:final failure):
        emit(
          state.copyWith(isCancelling: false, errorMessage: failure.message),
        );
        return false;
    }
  }
}
