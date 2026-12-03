import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_ids_state.freezed.dart';

@freezed
abstract class FavoriteIdsState with _$FavoriteIdsState {
  const factory FavoriteIdsState({
    @Default(<int>{}) Set<int> favoriteIds,
    @Default(<int>{}) Set<int> busyIds,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _FavoriteIdsState;
}
