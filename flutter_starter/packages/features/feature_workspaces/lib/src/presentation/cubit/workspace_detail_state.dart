import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace_detail_state.freezed.dart';

@freezed
abstract class WorkspaceDetailState with _$WorkspaceDetailState {
  const factory WorkspaceDetailState({
    @Default(false) bool isLoading,
    WorkspaceDetail? detail,
    @Default(<WorkspaceMediaItem>[]) List<WorkspaceMediaItem> media,
    @Default(<WorkspaceAmenityItem>[]) List<WorkspaceAmenityItem> amenities,
    @Default(<WorkspaceOperatingHour>[])
    List<WorkspaceOperatingHour> operatingHours,
    @Default(<WorkspaceFloorSummary>[]) List<WorkspaceFloorSummary> floorMaps,
    WorkspaceReviewsSummary? reviews,
    DateTime? selectedStart,
    DateTime? selectedEnd,
    String? slotValidationError,
    String? errorMessage,
  }) = _WorkspaceDetailState;
}
