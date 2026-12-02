part of 'stories_bloc.dart';

sealed class StoriesEvent {
  const StoriesEvent();
}

/// First load, retry after an error, or pull-to-refresh.
final class StoriesRequested extends StoriesEvent {
  const StoriesRequested();
}

/// The user scrolled near the end of the list.
final class StoriesNextPageRequested extends StoriesEvent {
  const StoriesNextPageRequested();
}
