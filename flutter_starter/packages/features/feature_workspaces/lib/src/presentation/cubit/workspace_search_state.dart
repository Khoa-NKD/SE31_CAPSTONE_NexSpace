import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace_search_state.freezed.dart';

enum SearchViewMode { list, map }

@freezed
abstract class WorkspaceSearchState with _$WorkspaceSearchState {
  const factory WorkspaceSearchState({
    @Default(WorkspaceSearchFilter()) WorkspaceSearchFilter filter,
    @Default(SearchViewMode.list) SearchViewMode viewMode,
    @Default(<WorkspaceSummary>[]) List<WorkspaceSummary> items,
    @Default(0) int totalElements,
    @Default(false) bool hasNext,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isLocating,
    @Default(false) bool isSavingSearch,
    @Default(<AmenityCatalogItem>[]) List<AmenityCatalogItem> amenityCatalog,
    WorkspaceSuggestions? suggestions,
    SearchCalendarResult? calendar,
    WorkspaceSummary? selectedMapWorkspace,
    String? infoMessage,
    String? errorMessage,
  }) = _WorkspaceSearchState;
}
