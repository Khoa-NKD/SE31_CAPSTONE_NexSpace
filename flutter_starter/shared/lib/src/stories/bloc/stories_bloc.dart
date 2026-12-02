import 'dart:math' as math;

import 'package:api_sdk/api_sdk.dart';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';

import 'package:shared/src/stories/models/story.dart';
import 'package:shared/src/stories/story_repository.dart';

part 'stories_event.dart';
part 'stories_state.dart';

class StoriesBloc extends Bloc<StoriesEvent, StoriesState> {
  StoriesBloc({required this._repository, this.pageSize = defaultPageSize})
    : assert(pageSize > 0, 'pageSize must be positive'),
      super(const StoriesState()) {
    // One handler for every event with droppable(): while ANY request runs,
    // new events are ignored. This stops a refresh and a next-page load from
    // overlapping and writing stale results into each other's state.
    on<StoriesEvent>(
      (event, emit) => switch (event) {
        StoriesRequested() => _onRequested(emit),
        StoriesNextPageRequested() => _onNextPageRequested(emit),
      },
      transformer: droppable(),
    );
  }

  static const defaultPageSize = 20;

  final StoryRepository _repository;
  final int pageSize;

  Future<void> _onRequested(Emitter<StoriesState> emit) async {
    // Keep the current stories visible during a refresh.
    emit(state.copyWith(status: StoriesStatus.loading, error: () => null));
    try {
      final ids = await _repository.fetchTopStoryIds();
      final pageIds = ids.take(pageSize).toList();
      final stories = await _repository.fetchStories(pageIds);
      emit(
        StoriesState(
          status: StoriesStatus.success,
          storyIds: ids,
          stories: stories,
          nextIndex: pageIds.length,
        ),
      );
    } on ApiException catch (exception) {
      // A failed refresh keeps the old list usable (status stays success,
      // pagination keeps working); only a failed first load is a failure.
      emit(
        state.copyWith(
          status: state.stories.isEmpty
              ? StoriesStatus.failure
              : StoriesStatus.success,
          error: () => _errorFor(exception),
        ),
      );
    }
  }

  Future<void> _onNextPageRequested(Emitter<StoriesState> emit) async {
    if (state.status != StoriesStatus.success || state.hasReachedEnd) return;

    emit(state.copyWith(isLoadingMore: true, error: () => null));
    final end = math.min(state.nextIndex + pageSize, state.storyIds.length);
    try {
      final more = await _repository.fetchStories(
        state.storyIds.sublist(state.nextIndex, end),
      );
      emit(
        state.copyWith(
          stories: List.unmodifiable([...state.stories, ...more]),
          nextIndex: end,
          isLoadingMore: false,
        ),
      );
    } on ApiException catch (exception) {
      emit(
        state.copyWith(isLoadingMore: false, error: () => _errorFor(exception)),
      );
    }
  }

  static StoriesError _errorFor(ApiException exception) => switch (exception) {
    NetworkException() => StoriesError.network,
    HttpStatusException() => StoriesError.server,
    ResponseFormatException() => StoriesError.invalidData,
  };
}
