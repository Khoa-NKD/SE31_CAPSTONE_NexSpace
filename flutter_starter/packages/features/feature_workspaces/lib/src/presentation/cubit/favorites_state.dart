import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorites_state.freezed.dart';

@freezed
abstract class FavoritesState with _$FavoritesState {
  const factory FavoritesState({
    @Default(false) bool isLoading,
    @Default(<WorkspaceSummary>[]) List<WorkspaceSummary> items,
    String? errorMessage,
  }) = _FavoritesState;
}
