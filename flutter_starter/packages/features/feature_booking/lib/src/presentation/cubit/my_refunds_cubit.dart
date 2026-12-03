import 'package:core/core.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:feature_booking/src/presentation/cubit/my_refunds_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyRefundsCubit extends Cubit<MyRefundsState> {
  MyRefundsCubit(this._repository) : super(const MyRefundsState());

  final BookingRepository _repository;

  Future<void> load({RefundStatus? statusFilter}) async {
    emit(
      state.copyWith(
        statusFilter: statusFilter,
        isLoading: true,
        errorMessage: null,
      ),
    );
    final results = await Future.wait([
      _repository.getMyRefunds(status: statusFilter, size: 30),
      if (state.banks.isEmpty) _repository.getBankCatalog(),
    ]);
    if (isClosed) return;

    final refundsRes = results[0] as Result<RefundPage>;
    final banks = results.length > 1
        ? switch (results[1] as Result<List<BankOption>>) {
            Ok(:final value) => value,
            Err() => state.banks,
          }
        : state.banks;

    switch (refundsRes) {
      case Ok(:final value):
        emit(
          state.copyWith(isLoading: false, items: value.items, banks: banks),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoading: false,
            banks: banks,
            errorMessage: failure.message,
          ),
        );
    }
  }

  Future<bool> updateBankInfo({
    required int refundId,
    required String bankName,
    required String bankBin,
    required String bankAccountNumber,
    required String bankAccountName,
  }) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final res = await _repository.updateRefundBankInfo(
      refundId: refundId,
      bankName: bankName,
      bankBin: bankBin,
      bankAccountNumber: bankAccountNumber,
      bankAccountName: bankAccountName,
    );
    if (isClosed) return false;
    switch (res) {
      case Ok(:final value):
        final nextItems = state.items
            .map((e) => e.id == refundId ? value : e)
            .toList();
        emit(
          state.copyWith(
            isSubmitting: false,
            items: nextItems,
            infoMessage: 'Đã cập nhật tài khoản nhận hoàn tiền.',
          ),
        );
        return true;
      case Err(:final failure):
        emit(
          state.copyWith(isSubmitting: false, errorMessage: failure.message),
        );
        return false;
    }
  }

  void clearMessages() {
    emit(state.copyWith(infoMessage: null, errorMessage: null));
  }
}
