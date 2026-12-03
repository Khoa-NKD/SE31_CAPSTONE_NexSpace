import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_refunds_state.freezed.dart';

@freezed
abstract class MyRefundsState with _$MyRefundsState {
  const factory MyRefundsState({
    RefundStatus? statusFilter,
    @Default(<RefundRequestRecord>[]) List<RefundRequestRecord> items,
    @Default(<BankOption>[]) List<BankOption> banks,
    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,
    String? infoMessage,
    String? errorMessage,
  }) = _MyRefundsState;
}
