import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_receipt_state.freezed.dart';

@freezed
abstract class InvoiceReceiptState with _$InvoiceReceiptState {
  const factory InvoiceReceiptState({
    required int bookingId,
    InvoiceDetail? invoice,
    @Default(true) bool isLoading,
    @Default(false) bool isDownloading,
    String? savedFilePath,
    String? infoMessage,
    String? errorMessage,
  }) = _InvoiceReceiptState;
}
