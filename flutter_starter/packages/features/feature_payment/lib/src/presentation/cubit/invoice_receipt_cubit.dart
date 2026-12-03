import 'package:core/core.dart';
import 'package:feature_payment/src/data/services/invoice_file_saver.dart';
import 'package:feature_payment/src/domain/repositories/payment_repository.dart';
import 'package:feature_payment/src/presentation/cubit/invoice_receipt_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InvoiceReceiptCubit extends Cubit<InvoiceReceiptState> {
  InvoiceReceiptCubit(this._repository)
    : super(const InvoiceReceiptState(bookingId: 0));

  final PaymentRepository _repository;

  Future<void> load(int bookingId) async {
    emit(InvoiceReceiptState(bookingId: bookingId, isLoading: true));
    final res = await _repository.getInvoice(bookingId);
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(state.copyWith(isLoading: false, invoice: value));
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<String?> downloadPdf() async {
    if (state.bookingId <= 0) return null;
    emit(state.copyWith(isDownloading: true, errorMessage: null));
    final res = await _repository.downloadInvoicePdfBytes(state.bookingId);
    if (isClosed) return null;
    switch (res) {
      case Ok(:final value):
        final path = await saveInvoicePdfBytes(
          bookingId: state.bookingId,
          bytes: value,
        );
        if (isClosed) return path;
        emit(
          state.copyWith(
            isDownloading: false,
            savedFilePath: path,
            infoMessage: path != null
                ? 'Đã lưu hóa đơn PDF tại: $path'
                : 'Đã tải dữ liệu hóa đơn (${value.length} bytes).',
          ),
        );
        return path;
      case Err(:final failure):
        emit(
          state.copyWith(isDownloading: false, errorMessage: failure.message),
        );
        return null;
    }
  }

  void clearMessages() =>
      emit(state.copyWith(errorMessage: null, infoMessage: null));
}
