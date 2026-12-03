import 'package:core/core.dart';
import 'package:feature_payment/src/data/services/invoice_file_saver.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/domain/repositories/payment_repository.dart';
import 'package:feature_payment/src/presentation/cubit/payment_history_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentHistoryCubit extends Cubit<PaymentHistoryState> {
  PaymentHistoryCubit(this._repository) : super(const PaymentHistoryState());

  final PaymentRepository _repository;

  Future<void> load({PaymentStatus? statusFilter}) async {
    emit(
      state.copyWith(
        statusFilter: statusFilter,
        isLoading: true,
        errorMessage: null,
      ),
    );
    final res = await _repository.getPaymentHistory(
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
    if (state.isLoadingMore || !state.hasNext) return;
    emit(state.copyWith(isLoadingMore: true, errorMessage: null));
    final res = await _repository.getPaymentHistory(
      status: state.statusFilter,
      page: state.page + 1,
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

  Future<void> downloadInvoice(int bookingId) async {
    emit(state.copyWith(isDownloading: true, errorMessage: null));
    final res = await _repository.downloadInvoicePdfBytes(bookingId);
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        final path = await saveInvoicePdfBytes(
          bookingId: bookingId,
          bytes: value,
        );
        if (isClosed) return;
        emit(
          state.copyWith(
            isDownloading: false,
            infoMessage: path != null
                ? 'Đã tải hóa đơn PDF về: $path'
                : 'Đã tải dữ liệu hóa đơn (${value.length} bytes).',
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(isDownloading: false, errorMessage: failure.message),
        );
    }
  }

  void clearMessages() =>
      emit(state.copyWith(errorMessage: null, infoMessage: null));
}
