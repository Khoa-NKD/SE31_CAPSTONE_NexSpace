import 'package:core/core.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/presentation/cubit/saved_searches_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SavedSearchesCubit extends Cubit<SavedSearchesState> {
  SavedSearchesCubit(this._repository) : super(const SavedSearchesState());

  final WorkspacesRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await _repository.getMySavedSearches();
    if (isClosed) return;
    switch (result) {
      case Ok(:final value):
        emit(state.copyWith(isLoading: false, items: value));
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<void> delete(int id) async {
    final previous = state.items;
    emit(state.copyWith(items: previous.where((e) => e.id != id).toList()));
    final result = await _repository.deleteSavedSearch(id);
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(state.copyWith(items: previous, errorMessage: failure.message));
    }
  }
}
