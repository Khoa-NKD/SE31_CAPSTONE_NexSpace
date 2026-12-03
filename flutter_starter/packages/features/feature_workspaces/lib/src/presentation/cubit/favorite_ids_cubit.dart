import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteIdsCubit extends Cubit<FavoriteIdsState> {
  FavoriteIdsCubit(this._repository, this._sessionReader)
    : super(const FavoriteIdsState()) {
    _sessionSub = _sessionReader.changes.listen(_onSessionChanged);
    if (_sessionReader.isAuthenticated) {
      loadFavoriteIds();
    }
  }

  final WorkspacesRepository _repository;
  final SessionReader _sessionReader;
  StreamSubscription<SessionSnapshot>? _sessionSub;
  bool _lastAuthenticated = false;

  Future<void> loadFavoriteIds() async {
    if (!_sessionReader.isAuthenticated) {
      _lastAuthenticated = false;
      emit(const FavoriteIdsState());
      return;
    }
    _lastAuthenticated = true;
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await _repository.getMyFavoriteIds();
    if (isClosed) return;
    switch (result) {
      case Ok(:final value):
        emit(state.copyWith(isLoading: false, favoriteIds: value));
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  /// Trả về `false` nếu người dùng chưa đăng nhập để UI điều hướng sang Login.
  Future<bool> toggleFavorite(int workspaceId) async {
    if (!_sessionReader.isAuthenticated) return false;
    if (state.busyIds.contains(workspaceId)) return true;

    final wasFavorited = state.favoriteIds.contains(workspaceId);
    final optimistic = Set<int>.from(state.favoriteIds);
    if (wasFavorited) {
      optimistic.remove(workspaceId);
    } else {
      optimistic.add(workspaceId);
    }
    final nextBusy = Set<int>.from(state.busyIds)..add(workspaceId);
    emit(
      state.copyWith(
        favoriteIds: optimistic,
        busyIds: nextBusy,
        errorMessage: null,
      ),
    );

    final result = wasFavorited
        ? await _repository.removeFavorite(workspaceId)
        : await _repository.addFavorite(workspaceId);
    if (isClosed) return true;

    final settledBusy = Set<int>.from(state.busyIds)..remove(workspaceId);
    switch (result) {
      case Ok(:final value):
        final synced = Set<int>.from(state.favoriteIds);
        if (value) {
          synced.add(workspaceId);
        } else {
          synced.remove(workspaceId);
        }
        emit(state.copyWith(favoriteIds: synced, busyIds: settledBusy));
      case Err(:final failure):
        final rollback = Set<int>.from(state.favoriteIds);
        if (wasFavorited) {
          rollback.add(workspaceId);
        } else {
          rollback.remove(workspaceId);
        }
        emit(
          state.copyWith(
            favoriteIds: rollback,
            busyIds: settledBusy,
            errorMessage: failure.message,
          ),
        );
    }
    return true;
  }

  void _onSessionChanged(SessionSnapshot snapshot) {
    if (isClosed) return;
    if (snapshot.isAuthenticated && !_lastAuthenticated) {
      loadFavoriteIds();
    } else if (!snapshot.isAuthenticated && _lastAuthenticated) {
      _lastAuthenticated = false;
      emit(const FavoriteIdsState());
    }
  }

  @override
  Future<void> close() {
    _sessionSub?.cancel();
    return super.close();
  }
}
