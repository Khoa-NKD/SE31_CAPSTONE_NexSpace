import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'seats_selection_state.freezed.dart';

enum SeatsViewMode { map2d, list }

@freezed
abstract class SeatsSelectionState with _$SeatsSelectionState {
  const factory SeatsSelectionState({
    required int workspaceId,
    required String startTime,
    required String endTime,
    @Default(PriceType.hourly) PriceType priceType,
    @Default(SeatsViewMode.map2d) SeatsViewMode viewMode,
    @Default(<FloorPlanLayout>[]) List<FloorPlanLayout> floors,
    @Default(0) int selectedFloorIndex,
    @Default(<int, ResourceAvailability>{})
    Map<int, ResourceAvailability> availabilityByResourceId,
    SeatCategory? categoryFilter,
    FloorResourceNode? selectedResource,
    PublicResourceDetail? selectedResourceDetail,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingDetail,
    @Default(false) bool isSseConnected,
    String? sseNotice,
    String? errorMessage,
  }) = _SeatsSelectionState;
}
