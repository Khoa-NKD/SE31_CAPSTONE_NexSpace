import 'package:core/core.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorites_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repository) : super(const FavoritesState());

  final WorkspacesRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await _repository.getMyFavorites(size: 50);
    if (isClosed) return;
    switch (result) {
      case Ok(:final value):
        emit(state.copyWith(isLoading: false, items: value));
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<void> remove(int workspaceId) async {
    final previous = state.items;
    emit(
      state.copyWith(
        items: previous.where((w) => w.id != workspaceId).toList(),
      ),
    );
    final result = await _repository.removeFavorite(workspaceId);
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(state.copyWith(items: previous, errorMessage: failure.message));
    }
  }
}
