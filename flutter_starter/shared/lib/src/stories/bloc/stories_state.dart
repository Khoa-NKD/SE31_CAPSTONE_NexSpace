part of 'stories_bloc.dart';

enum StoriesStatus { initial, loading, success, failure }

/// Why a load failed. The app turns this into user-facing text, so this
/// package stays free of UI strings.
enum StoriesError { network, server, invalidData }

final class StoriesState extends Equatable {
  const StoriesState({
    this.status = StoriesStatus.initial,
    this.storyIds = const [],
    this.stories = const [],
    this.nextIndex = 0,
    this.isLoadingMore = false,
    this.error,
  });

  final StoriesStatus status;

  /// Every top story id, in ranking order.
  final List<int> storyIds;

  /// Stories loaded so far.
  final List<Story> stories;

  /// Position in [storyIds] where the next page starts.
  final int nextIndex;

  final bool isLoadingMore;

  /// Set when the last request failed. With [StoriesStatus.success] it means
  /// a later page failed while earlier stories are still on screen.
  final StoriesError? error;

  bool get hasReachedEnd => nextIndex >= storyIds.length;

  StoriesState copyWith({
    StoriesStatus? status,
    List<int>? storyIds,
    List<Story>? stories,
    int? nextIndex,
    bool? isLoadingMore,
    StoriesError? Function()? error,
  }) {
    return StoriesState(
      status: status ?? this.status,
      storyIds: storyIds ?? this.storyIds,
      stories: stories ?? this.stories,
      nextIndex: nextIndex ?? this.nextIndex,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error != null ? error() : this.error,
    );
  }

  @override
  List<Object?> get props => [
    status,
    storyIds,
    stories,
    nextIndex,
    isLoadingMore,
    error,
  ];
}
