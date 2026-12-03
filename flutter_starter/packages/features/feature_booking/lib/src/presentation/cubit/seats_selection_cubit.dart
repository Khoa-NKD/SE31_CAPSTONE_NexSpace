import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:feature_booking/src/domain/utils/resource_status_helper.dart';
import 'package:feature_booking/src/presentation/cubit/seats_selection_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SeatsSelectionCubit extends Cubit<SeatsSelectionState> {
  SeatsSelectionCubit(this._repository)
    : super(
        const SeatsSelectionState(workspaceId: 0, startTime: '', endTime: ''),
      );

  final BookingRepository _repository;
  StreamSubscription<AvailabilitySseEvent>? _sseSub;

  Future<void> initialize({
    required int workspaceId,
    required String startTime,
    required String endTime,
    PriceType priceType = PriceType.hourly,
  }) async {
    emit(
      state.copyWith(
        workspaceId: workspaceId,
        startTime: startTime,
        endTime: endTime,
        priceType: priceType,
        isLoading: true,
        errorMessage: null,
      ),
    );

    final floorsRes = await _repository.getFloorMaps(workspaceId);
    if (isClosed) return;
    switch (floorsRes) {
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
        return;
      case Ok(:final value):
        emit(state.copyWith(floors: value, selectedFloorIndex: 0));
    }

    await refreshAvailability();
    if (isClosed) return;
    _subscribeSse(workspaceId);
  }

  Future<void> refreshAvailability() async {
    if (state.workspaceId <= 0 || state.floors.isEmpty) {
      emit(state.copyWith(isLoading: false));
      return;
    }
    final activeFloor = state.floors[state.selectedFloorIndex];
    final res = await _repository.getFloorAvailability(
      workspaceId: state.workspaceId,
      startTime: state.startTime,
      endTime: state.endTime,
      floorId: activeFloor.id,
    );
    if (isClosed) return;

    switch (res) {
      case Ok(:final value):
        final map = <int, ResourceAvailability>{
          for (final item in value) item.resourceId: item,
        };
        var selected = state.selectedResource;
        var detail = state.selectedResourceDetail;
        String? notice;
        if (selected != null) {
          final status = resolveEffectiveStatus(selected, map[selected.id]);
          if (!status.available) {
            selected = null;
            detail = null;
            notice = 'Chỗ ngồi bạn vừa chọn đã có người khác giữ hoặc đặt.';
          }
        }
        emit(
          state.copyWith(
            isLoading: false,
            availabilityByResourceId: map,
            selectedResource: selected,
            selectedResourceDetail: detail,
            sseNotice: notice,
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<void> selectFloor(int index) async {
    if (index < 0 || index >= state.floors.length) return;
    emit(
      state.copyWith(
        selectedFloorIndex: index,
        selectedResource: null,
        selectedResourceDetail: null,
        isLoading: true,
      ),
    );
    await refreshAvailability();
  }

  void setViewMode(SeatsViewMode mode) {
    emit(state.copyWith(viewMode: mode));
  }

  void setCategoryFilter(SeatCategory? filter) {
    emit(state.copyWith(categoryFilter: filter));
  }

  Future<void> updateTimeRange({
    required String startTime,
    required String endTime,
  }) async {
    emit(
      state.copyWith(
        startTime: startTime,
        endTime: endTime,
        selectedResource: null,
        selectedResourceDetail: null,
        isLoading: true,
      ),
    );
    await refreshAvailability();
  }

  Future<void> selectResource(FloorResourceNode node) async {
    final availability = state.availabilityByResourceId[node.id];
    final effective = resolveEffectiveStatus(node, availability);
    if (!effective.available) {
      emit(
        state.copyWith(
          sseNotice:
              'Chỗ ngồi ${node.code} hiện không khả dụng trong khung giờ này.',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        selectedResource: node,
        selectedResourceDetail: null,
        isLoadingDetail: true,
        sseNotice: null,
      ),
    );
    final res = await _repository.getResourceDetail(
      workspaceId: state.workspaceId,
      resourceId: node.id,
    );
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(isLoadingDetail: false, selectedResourceDetail: value),
        );
      case Err():
        emit(state.copyWith(isLoadingDetail: false));
    }
  }

  void clearSelection() {
    emit(state.copyWith(selectedResource: null, selectedResourceDetail: null));
  }

  void clearMessages() {
    emit(state.copyWith(sseNotice: null, errorMessage: null));
  }

  void _subscribeSse(int workspaceId) {
    _sseSub?.cancel();
    _sseSub = _repository
        .streamAvailabilityEvents(workspaceId)
        .listen(
          (event) {
            if (isClosed) return;
            if (event.eventType == 'INIT') {
              emit(state.copyWith(isSseConnected: true));
              return;
            }
            emit(state.copyWith(isSseConnected: true));
            refreshAvailability();
          },
          onError: (_) {
            if (!isClosed) emit(state.copyWith(isSseConnected: false));
          },
          onDone: () {
            if (!isClosed) emit(state.copyWith(isSseConnected: false));
          },
        );
  }

  @override
  Future<void> close() {
    _sseSub?.cancel();
    return super.close();
  }
}
