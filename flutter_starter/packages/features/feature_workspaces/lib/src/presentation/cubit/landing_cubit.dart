import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/domain/services/device_location_service.dart';
import 'package:feature_workspaces/src/domain/utils/preference_scoring.dart';
import 'package:feature_workspaces/src/presentation/cubit/landing_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LandingCubit extends Cubit<LandingState> {
  LandingCubit(this._repository, this._locationService, this._sessionReader)
    : super(const LandingState()) {
    _lastAuth = _sessionReader.isAuthenticated;
    _sessionSub = _sessionReader.changes.listen(_onSessionChanged);
  }

  final WorkspacesRepository _repository;
  final DeviceLocationService _locationService;
  final SessionReader _sessionReader;
  StreamSubscription<SessionSnapshot>? _sessionSub;
  Timer? _suggestTimer;
  late bool _lastAuth;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final results = await Future.wait([
      _repository.getFeaturedWorkspaces(),
      _repository.searchWorkspaces(
        const WorkspaceSearchFilter(sortBy: 'popular', size: 16),
      ),
      _repository.getPersonalPreferences(),
    ]);
    if (isClosed) return;

    final featuredRes = results[0] as Result<List<WorkspaceSummary>>;
    final exploreRes = results[1] as Result<WorkspacePage>;
    final prefRes = results[2] as Result<WorkspacePersonalPreferences?>;

    final featured = switch (featuredRes) {
      Ok(:final value) => value,
      Err() => <WorkspaceSummary>[],
    };
    final explore = switch (exploreRes) {
      Ok(:final value) => value.items,
      Err() => <WorkspaceSummary>[],
    };
    final prefs = switch (prefRes) {
      Ok(:final value) => value,
      Err() => null,
    };

    final String? errorMessage;
    if (featured.isEmpty && explore.isEmpty) {
      errorMessage = switch (exploreRes) {
        Err(:final failure) => failure.message,
        Ok() => null,
      };
    } else {
      errorMessage = null;
    }

    final pool = <int, WorkspaceSummary>{
      for (final ws in featured) ws.id: ws,
      for (final ws in explore) ws.id: ws,
    }.values.toList();

    final recommended = hasConfiguredPreferences(prefs)
        ? sortWorkspacesByPreferences(pool, prefs)
              .where((w) => calculateWorkspacePreferenceScore(w, prefs).isMatch)
              .take(6)
              .toList()
        : const <WorkspaceSummary>[];

    emit(
      state.copyWith(
        isLoading: false,
        featured: featured,
        explore: explore,
        recommended: recommended,
        preferences: prefs,
        errorMessage: errorMessage,
      ),
    );
  }

  void querySuggestions(String query) {
    _suggestTimer?.cancel();
    if (query.trim().isEmpty) {
      emit(state.copyWith(suggestions: null, isLoadingSuggestions: false));
      return;
    }
    emit(state.copyWith(isLoadingSuggestions: true));
    _suggestTimer = Timer(const Duration(milliseconds: 280), () async {
      final result = await _repository.getSearchSuggestions(query.trim());
      if (isClosed) return;
      switch (result) {
        case Ok(:final value):
          emit(state.copyWith(suggestions: value, isLoadingSuggestions: false));
        case Err():
          emit(state.copyWith(isLoadingSuggestions: false));
      }
    });
  }

  Future<GeoPoint?> detectCurrentPoint() async {
    emit(state.copyWith(isLocatingNearby: true));
    final point = await _locationService.getCurrentLocation();
    if (isClosed) return point;
    emit(state.copyWith(isLocatingNearby: false));
    return point;
  }

  void _onSessionChanged(SessionSnapshot snapshot) {
    if (isClosed) return;
    if (snapshot.isAuthenticated != _lastAuth) {
      _lastAuth = snapshot.isAuthenticated;
      load();
    }
  }

  @override
  Future<void> close() {
    _suggestTimer?.cancel();
    _sessionSub?.cancel();
    return super.close();
  }
}
