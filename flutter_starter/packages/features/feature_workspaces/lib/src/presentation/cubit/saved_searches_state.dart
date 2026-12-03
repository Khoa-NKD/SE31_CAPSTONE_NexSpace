import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'saved_searches_state.freezed.dart';

@freezed
abstract class SavedSearchesState with _$SavedSearchesState {
  const factory SavedSearchesState({
    @Default(false) bool isLoading,
    @Default(<SavedSearchFilter>[]) List<SavedSearchFilter> items,
    String? errorMessage,
  }) = _SavedSearchesState;
}
