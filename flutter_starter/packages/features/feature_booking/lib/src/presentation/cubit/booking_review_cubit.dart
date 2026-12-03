import 'package:core/core.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:feature_booking/src/presentation/cubit/booking_hold_timer.dart';
import 'package:feature_booking/src/presentation/cubit/booking_review_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingReviewCubit extends Cubit<BookingReviewState> {
  BookingReviewCubit(this._repository)
    : super(const BookingReviewState(startTime: '', endTime: ''));

  final BookingRepository _repository;
  final BookingHoldTimer _holdTimer = BookingHoldTimer();

  Future<void> initialize({
    int? workspaceId,
    int? resourceId,
    int? bookingId,
    String? bookingCode,
    String? startTime,
    String? endTime,
    PriceType priceType = PriceType.hourly,
    int partySize = 1,
  }) async {
    emit(
      state.copyWith(
        workspaceId: workspaceId,
        resourceId: resourceId,
        startTime: startTime ?? '',
        endTime: endTime ?? '',
        priceType: priceType,
        partySize: partySize,
        isLoading: true,
        errorMessage: null,
      ),
    );

    await _hydrateExistingBooking(bookingId, bookingCode);

    final wsId = state.workspaceId;
    final resId = state.resourceId;
    if (wsId != null) {
      final addonsRes = await _repository.getWorkspaceAddons(wsId);
      if (isClosed) return;
      if (addonsRes case Ok(:final value)) {
        emit(state.copyWith(availableAddons: value));
      }
    }

    if (wsId != null &&
        resId != null &&
        state.startTime.isNotEmpty &&
        state.endTime.isNotEmpty) {
      await Future.wait([
        _recalculatePrice(),
        if (state.createdBooking == null) _acquireHold(),
      ]);
    }

    if (!isClosed) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> _acquireHold({String? turnstileToken}) async {
    final resId = state.resourceId;
    if (resId == null) return;
    emit(
      state.copyWith(isHolding: true, isConflict: false, errorMessage: null),
    );

    final result = await _repository.holdResource(
      resourceId: resId,
      startTime: state.startTime,
      endTime: state.endTime,
      partySize: state.partySize,
      priceType: state.priceType,
      amenityIds: state.selectedAmenityIds,
      notes: state.notes.trim().isEmpty ? null : state.notes.trim(),
      turnstileToken: turnstileToken,
    );
    if (isClosed) return;

    switch (result) {
      case Ok(:final value):
        emit(
          state.copyWith(
            isHolding: false,
            activeHold: value,
            holdExpired: false,
            infoMessage: value.isReused
                ? 'Đang tiếp tục phiên giữ chỗ hiện tại của bạn.'
                : 'Đã giữ chỗ tạm thời cho bạn.',
          ),
        );
        _startCountdown(
          value.holdExpiresAt,
          value.serverTime,
          value.ttlSeconds,
        );
      case Err(:final failure):
        _emitFailure(failure, holding: false);
    }
  }

  Future<void> _hydrateExistingBooking(int? bookingId, String? code) async {
    if (bookingId == null && (code == null || code.isEmpty)) return;
    final res = bookingId != null
        ? await _repository.getBookingById(bookingId)
        : await _repository.getBookingByCode(code!);
    if (isClosed) return;
    if (res case Ok(:final value)) {
      emit(
        state.copyWith(
          workspaceId: value.workspaceId ?? state.workspaceId,
          resourceId: value.resourceId ?? state.resourceId,
          startTime: value.startTime ?? state.startTime,
          endTime: value.endTime ?? state.endTime,
          priceType: value.priceType,
          partySize: value.partySize,
          createdBooking: value,
        ),
      );
      _startCountdown(
        value.holdExpiresAt,
        value.serverTime,
        value.remainingSeconds,
      );
    }
  }

  void _emitFailure(Failure failure, {bool? holding, bool? submitting}) {
    emit(
      state.copyWith(
        isHolding: holding ?? state.isHolding,
        isSubmitting: submitting ?? state.isSubmitting,
        isConflict: failure is ConflictFailure,
        errorMessage: failure.message,
      ),
    );
  }

  Future<void> _recalculatePrice() async {
    final wsId = state.workspaceId;
    final resId = state.resourceId;
    if (wsId == null || resId == null) return;
    final res = await _repository.calculatePrice(
      workspaceId: wsId,
      resourceId: resId,
      startTime: state.startTime,
      endTime: state.endTime,
      priceType: state.priceType,
      amenityIds: state.selectedAmenityIds,
    );
    if (isClosed) return;
    if (res case Ok(:final value)) {
      emit(state.copyWith(priceCalculation: value));
    }
  }

  Future<void> toggleAddon(int amenityId) async {
    final updated = List<int>.from(state.selectedAmenityIds);
    if (updated.contains(amenityId)) {
      updated.remove(amenityId);
    } else {
      updated.add(amenityId);
    }
    emit(state.copyWith(selectedAmenityIds: updated));
    await _recalculatePrice();

    final holdBookingId =
        state.activeHold?.bookingId ?? state.createdBooking?.id;
    if (holdBookingId != null && !state.holdExpired) {
      await _repository.updateBookingAddons(
        bookingId: holdBookingId,
        amenityIds: updated,
      );
    }
  }

  Future<void> setPartySize(int partySize) async {
    if (partySize >= 1) emit(state.copyWith(partySize: partySize));
  }

  Future<void> setPriceType(PriceType priceType) async {
    emit(state.copyWith(priceType: priceType));
    await _recalculatePrice();
  }

  void setNotes(String value) => emit(state.copyWith(notes: value));

  Future<bool> releaseHold() async {
    final holdBookingId =
        state.activeHold?.bookingId ?? state.createdBooking?.id;
    if (holdBookingId == null) return true;
    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final res = await _repository.releaseHold(holdBookingId);
    if (isClosed) return false;
    switch (res) {
      case Ok():
        _holdTimer.cancel();
        emit(
          state.copyWith(
            isSubmitting: false,
            activeHold: null,
            createdBooking: null,
            remainingSeconds: 0,
            infoMessage: 'Đã giải phóng chỗ ngồi.',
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

  Future<BookingRecord?> confirmBooking({String? turnstileToken}) async {
    final existingId = state.createdBooking?.id ?? state.activeHold?.bookingId;
    if (existingId != null && !state.holdExpired) {
      emit(state.copyWith(isSubmitting: true, errorMessage: null));
      final detailRes = await _repository.getBookingById(existingId);
      if (isClosed) return null;
      switch (detailRes) {
        case Ok(:final value):
          emit(state.copyWith(isSubmitting: false, createdBooking: value));
          return value;
        case Err(:final failure):
          emit(
            state.copyWith(isSubmitting: false, errorMessage: failure.message),
          );
          return null;
      }
    }

    final wsId = state.workspaceId;
    final resId = state.resourceId;
    if (wsId == null || resId == null) return null;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final result = await _repository.createBooking(
      workspaceId: wsId,
      resourceId: resId,
      startTime: state.startTime,
      endTime: state.endTime,
      partySize: state.partySize,
      priceType: state.priceType,
      amenityIds: state.selectedAmenityIds,
      notes: state.notes.trim().isEmpty ? null : state.notes.trim(),
      turnstileToken: turnstileToken,
    );
    if (isClosed) return null;

    switch (result) {
      case Ok(:final value):
        emit(state.copyWith(isSubmitting: false, createdBooking: value));
        return value;
      case Err(:final failure):
        _emitFailure(failure, submitting: false);
        return null;
    }
  }

  void _startCountdown(String? exp, String? srv, int? fallbackSecs) =>
      _holdTimer.start(
        holdExpiresAt: exp,
        serverTime: srv,
        fallbackSeconds: fallbackSecs,
        onTick: (secs, expired) {
          if (!isClosed) {
            emit(state.copyWith(remainingSeconds: secs, holdExpired: expired));
          }
        },
      );

  void clearMessages() =>
      emit(state.copyWith(errorMessage: null, infoMessage: null));

  @override
  Future<void> close() {
    _holdTimer.cancel();
    return super.close();
  }
}
