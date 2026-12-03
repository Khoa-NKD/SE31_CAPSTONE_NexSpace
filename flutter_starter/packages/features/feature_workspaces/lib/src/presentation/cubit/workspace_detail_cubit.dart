import 'package:core/core.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/domain/utils/operating_hours_helper.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkspaceDetailCubit extends Cubit<WorkspaceDetailState> {
  WorkspaceDetailCubit(this._repository, this._sessionReader)
    : super(const WorkspaceDetailState());

  final WorkspacesRepository _repository;
  final SessionReader _sessionReader;

  Future<void> load(int workspaceId) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final results = await Future.wait([
      _repository.getWorkspaceDetail(workspaceId),
      _repository.getWorkspaceMedia(workspaceId),
      _repository.getWorkspaceAmenities(workspaceId),
      _repository.getWorkspaceOperatingHours(workspaceId),
      _repository.getWorkspaceFloorMaps(workspaceId),
      _repository.getWorkspaceReviews(workspaceId),
    ]);
    if (isClosed) return;

    final detailRes = results[0] as Result<WorkspaceDetail>;
    switch (detailRes) {
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
        return;
      case Ok(:final value):
        final media = switch (results[1] as Result<List<WorkspaceMediaItem>>) {
          Ok(:final value) => value,
          Err() => const <WorkspaceMediaItem>[],
        };
        final amenities = switch (results[2]
            as Result<List<WorkspaceAmenityItem>>) {
          Ok(:final value) => value,
          Err() => const <WorkspaceAmenityItem>[],
        };
        final opHours = switch (results[3]
            as Result<List<WorkspaceOperatingHour>>) {
          Ok(:final value) =>
            value.isNotEmpty ? value : valueOrFallback(value, value: value),
          Err() => value.operatingHours,
        };
        final resolvedHours = opHours.isNotEmpty
            ? opHours
            : value.operatingHours;
        final floors = switch (results[4]
            as Result<List<WorkspaceFloorSummary>>) {
          Ok(:final value) => value,
          Err() => const <WorkspaceFloorSummary>[],
        };
        final reviews = switch (results[5] as Result<WorkspaceReviewsSummary>) {
          Ok(:final value) => value,
          Err() => null,
        };

        emit(
          state.copyWith(
            isLoading: false,
            detail: value,
            media: media,
            amenities: amenities,
            operatingHours: resolvedHours,
            floorMaps: floors,
            reviews: reviews,
          ),
        );
    }
  }

  List<WorkspaceOperatingHour> valueOrFallback(
    List<WorkspaceOperatingHour> list, {
    required List<WorkspaceOperatingHour> value,
  }) => list;

  void selectTimeRange(DateTime start, DateTime end) {
    final detail = state.detail;
    String? error;
    if (!end.isAfter(start)) {
      error = 'Giờ kết thúc phải sau giờ bắt đầu';
    } else if (detail != null) {
      error = holidayBookingError(
        holidayPeriods: detail.holidayPeriods,
        holidayCodes: detail.holidayCodes,
        holidaySchedules: detail.holidaySchedules,
        holidayCalendarThroughYear: detail.holidayCalendarThroughYear,
        from: start,
        to: end,
      );
      if (error == null &&
          state.operatingHours.isNotEmpty &&
          !coversOperatingHours(state.operatingHours, start, end)) {
        error = 'Khung giờ đã chọn nằm ngoài giờ hoạt động của không gian';
      }
    }

    emit(
      state.copyWith(
        selectedStart: start,
        selectedEnd: end,
        slotValidationError: error,
      ),
    );
  }

  Future<bool> toggleReviewHelpful(int reviewId) async {
    if (!_sessionReader.isAuthenticated) return false;
    final detail = state.detail;
    final summary = state.reviews;
    if (detail == null || summary == null) return true;

    final result = await _repository.toggleReviewHelpful(
      workspaceId: detail.id,
      reviewId: reviewId,
    );
    if (isClosed) return true;

    if (result case Ok(:final value)) {
      final updatedReviews = summary.reviews.map((r) {
        if (r.id != reviewId) return r;
        final delta = value == r.userHasReacted ? 0 : (value ? 1 : -1);
        return r.copyWith(
          userHasReacted: value,
          helpfulCount: (r.helpfulCount + delta).clamp(0, 999999),
        );
      }).toList();
      emit(state.copyWith(reviews: summary.copyWith(reviews: updatedReviews)));
    }
    return true;
  }
}
