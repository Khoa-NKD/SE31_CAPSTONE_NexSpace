import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_workspaces/src/data/models/workspace_enums.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/domain/services/device_location_service.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkspaceSearchCubit extends Cubit<WorkspaceSearchState> {
  WorkspaceSearchCubit(this._repository, this._locationService)
    : super(const WorkspaceSearchState());

  final WorkspacesRepository _repository;
  final DeviceLocationService _locationService;
  Timer? _suggestTimer;

  Future<void> initialize(WorkspaceSearchFilter initialFilter) async {
    emit(state.copyWith(filter: initialFilter));
    await Future.wait([
      _loadAmenities(),
      if (initialFilter.nearbyOnly &&
          (initialFilter.lat == null || initialFilter.lng == null))
        enableNearbyFromGps()
      else
        executeSearch(),
    ]);
  }

  Future<void> _loadAmenities() async {
    final result = await _repository.getAmenityCatalog();
    if (isClosed) return;
    if (result case Ok(:final value)) {
      emit(state.copyWith(amenityCatalog: value));
    }
  }

  void updateFilter(WorkspaceSearchFilter nextFilter, {bool searchNow = true}) {
    emit(
      state.copyWith(
        filter: nextFilter.copyWith(page: 1),
        selectedMapWorkspace: null,
      ),
    );
    if (searchNow) {
      executeSearch();
    }
  }

  void setViewMode(SearchViewMode mode) {
    emit(state.copyWith(viewMode: mode));
  }

  void selectMapWorkspace(WorkspaceSummary? workspace) {
    emit(state.copyWith(selectedMapWorkspace: workspace));
  }

  void querySuggestions(String query) {
    _suggestTimer?.cancel();
    if (query.trim().isEmpty) {
      emit(state.copyWith(suggestions: null));
      return;
    }
    _suggestTimer = Timer(const Duration(milliseconds: 250), () async {
      final res = await _repository.getSearchSuggestions(query.trim());
      if (isClosed) return;
      if (res case Ok(:final value)) {
        emit(state.copyWith(suggestions: value));
      }
    });
  }

  void clearSuggestions() {
    _suggestTimer?.cancel();
    emit(state.copyWith(suggestions: null));
  }

  Future<void> executeSearch() async {
    final f = state.filter.copyWith(page: 1);
    emit(
      state.copyWith(
        filter: f,
        isLoading: true,
        errorMessage: null,
        infoMessage: null,
      ),
    );
    final res = await _fetchPage(f);
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(
            isLoading: false,
            items: value.items,
            totalElements: value.totalElements,
            hasNext: value.hasNext,
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasNext) return;
    final nextFilter = state.filter.copyWith(page: state.filter.page + 1);
    emit(state.copyWith(isLoadingMore: true));
    final res = await _fetchPage(nextFilter);
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(
            isLoadingMore: false,
            filter: nextFilter,
            items: [...state.items, ...value.items],
            totalElements: value.totalElements,
            hasNext: value.hasNext,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(isLoadingMore: false, errorMessage: failure.message),
        );
    }
  }

  Future<bool> enableNearbyFromGps() async {
    emit(state.copyWith(isLocating: true, errorMessage: null));
    final point = await _locationService.getCurrentLocation();
    if (isClosed) return false;
    if (point == null) {
      emit(
        state.copyWith(
          isLocating: false,
          infoMessage:
              'Không lấy được GPS tự động. Vui lòng chọn khu vực nhanh để tìm lân cận.',
        ),
      );
      return false;
    }
    emit(
      state.copyWith(
        isLocating: false,
        filter: state.filter.copyWith(
          nearbyOnly: true,
          lat: point.lat,
          lng: point.lng,
          page: 1,
        ),
      ),
    );
    await executeSearch();
    return true;
  }

  Future<void> setNearbyCoordinates(GeoPoint point, {double? radiusKm}) async {
    emit(
      state.copyWith(
        filter: state.filter.copyWith(
          nearbyOnly: true,
          lat: point.lat,
          lng: point.lng,
          radiusKm: radiusKm ?? state.filter.radiusKm,
          page: 1,
        ),
      ),
    );
    await executeSearch();
  }

  void disableNearby() {
    updateFilter(
      state.filter.copyWith(nearbyOnly: false, lat: null, lng: null),
    );
  }

  Future<void> loadSearchCalendar(String from, String to) async {
    final res = await _repository.getSearchCalendar(
      from: from,
      to: to,
      filters: state.filter,
    );
    if (isClosed) return;
    if (res case Ok(:final value)) {
      emit(state.copyWith(calendar: value));
    }
  }

  Future<bool> saveCurrentSearch(String name) async {
    if (name.trim().isEmpty) {
      emit(state.copyWith(errorMessage: 'Vui lòng nhập tên bộ lọc'));
      return false;
    }
    emit(state.copyWith(isSavingSearch: true, errorMessage: null));
    final f = state.filter;
    final criteria = SavedSearchCriteria(
      search: f.search,
      category: f.category == null
          ? null
          : workspaceCategoryToQuery(f.category!),
      city: f.city,
      district: f.district,
      minPrice: f.minPrice,
      maxPrice: f.maxPrice,
      amenityIds: f.amenityIds,
      seatTypes: f.resourceCategories
          .map((e) => e == ResourceCategoryType.desk ? 'DESK' : 'ROOM')
          .toList(),
      minRating: f.minRating,
      sortBy: f.sortBy,
      sortOrder: f.sortDir,
    );
    final res = await _repository.createSavedSearch(
      name: name,
      criteria: criteria,
    );
    if (isClosed) return false;
    switch (res) {
      case Ok():
        emit(
          state.copyWith(
            isSavingSearch: false,
            infoMessage: 'Đã lưu bộ lọc "$name"',
          ),
        );
        return true;
      case Err(:final failure):
        emit(
          state.copyWith(isSavingSearch: false, errorMessage: failure.message),
        );
        return false;
    }
  }

  void clearMessages() {
    emit(state.copyWith(infoMessage: null, errorMessage: null));
  }

  Future<Result<WorkspacePage>> _fetchPage(WorkspaceSearchFilter f) {
    if (f.nearbyOnly && f.lat != null && f.lng != null) {
      return _repository.getNearbyWorkspaces(
        lat: f.lat!,
        lng: f.lng!,
        radiusKm: f.radiusKm,
        page: f.page,
        size: f.size,
      );
    }
    return _repository.searchWorkspaces(f);
  }

  @override
  Future<void> close() {
    _suggestTimer?.cancel();
    return super.close();
  }
}
