import 'package:core/core.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:feature_booking/src/presentation/cubit/my_bookings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyBookingsCubit extends Cubit<MyBookingsState> {
  MyBookingsCubit(this._repository) : super(const MyBookingsState());

  final BookingRepository _repository;

  Future<void> load({BookingStatus? statusFilter}) async {
    emit(
      state.copyWith(
        statusFilter: statusFilter,
        isLoading: true,
        errorMessage: null,
      ),
    );
    final res = await _repository.getMyBookings(
      status: statusFilter,
      page: 1,
      size: 12,
    );
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(
            isLoading: false,
            items: value.items,
            page: value.page,
            totalElements: value.totalElements,
            hasNext: value.hasNext,
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasNext) return;
    final nextPage = state.page + 1;
    emit(state.copyWith(isLoadingMore: true));
    final res = await _repository.getMyBookings(
      status: state.statusFilter,
      page: nextPage,
      size: 12,
    );
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(
            isLoadingMore: false,
            items: [...state.items, ...value.items],
            page: value.page,
            totalElements: value.totalElements,
            hasNext: value.hasNext,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(isLoadingMore: false, errorMessage: failure.message),
        );
    }
  }

  Future<CancellationPreview?> fetchCancellationPreview(int bookingId) async {
    final results = await Future.wait([
      _repository.getCancellationPreview(bookingId),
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
    if (banks != state.banks) {
      emit(state.copyWith(banks: banks));
    }

    switch (previewRes) {
      case Ok(:final value):
        return value;
      case Err(:final failure):
        emit(state.copyWith(errorMessage: failure.message));
        return null;
    }
  }

  Future<bool> cancelBooking({
    required int bookingId,
    String? reason,
    String? bankName,
    String? bankBin,
    String? bankAccountNumber,
    String? bankAccountName,
  }) async {
    emit(state.copyWith(isCancelling: true, errorMessage: null));
    final res = await _repository.cancelBooking(
      bookingId: bookingId,
      reason: reason,
      bankName: bankName,
      bankBin: bankBin,
      bankAccountNumber: bankAccountNumber,
      bankAccountName: bankAccountName,
    );
    if (isClosed) return false;
    switch (res) {
      case Ok(:final value):
        final updated = state.items
            .map((e) => e.id == bookingId ? value : e)
            .toList();
        emit(
          state.copyWith(
            isCancelling: false,
            items: updated,
            infoMessage: 'Đã huỷ đơn đặt chỗ #${value.bookingCode}',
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

  void clearMessages() {
    emit(state.copyWith(infoMessage: null, errorMessage: null));
  }
}
