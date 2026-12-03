import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'landing_state.freezed.dart';

@freezed
abstract class LandingState with _$LandingState {
  const factory LandingState({
    @Default(false) bool isLoading,
    @Default(<WorkspaceSummary>[]) List<WorkspaceSummary> featured,
    @Default(<WorkspaceSummary>[]) List<WorkspaceSummary> recommended,
    @Default(<WorkspaceSummary>[]) List<WorkspaceSummary> explore,
    WorkspacePersonalPreferences? preferences,
    WorkspaceSuggestions? suggestions,
    @Default(false) bool isLoadingSuggestions,
    @Default(false) bool isLocatingNearby,
    String? errorMessage,
  }) = _LandingState;
}
