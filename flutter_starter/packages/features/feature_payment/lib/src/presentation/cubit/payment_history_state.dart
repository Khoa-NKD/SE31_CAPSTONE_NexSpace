import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_history_state.freezed.dart';

@freezed
abstract class PaymentHistoryState with _$PaymentHistoryState {
  const factory PaymentHistoryState({
    @Default([]) List<PaymentTransaction> items,
    PaymentStatus? statusFilter,
    @Default(1) int page,
    @Default(0) int totalElements,
    @Default(false) bool hasNext,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isDownloading,
    String? infoMessage,
    String? errorMessage,
  }) = _PaymentHistoryState;
}
