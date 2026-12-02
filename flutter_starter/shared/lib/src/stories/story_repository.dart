import 'package:api_sdk/api_sdk.dart';

import 'package:shared/src/stories/models/story.dart';

/// Turns raw Hacker News JSON into [Story] models.
/// Throws [ApiException] when the network or the server fails.
class StoryRepository {
  StoryRepository({HackerNewsApi? api}) : _api = api ?? HackerNewsApi();

  final HackerNewsApi _api;

  Future<List<int>> fetchTopStoryIds() => _api.fetchTopStoryIds();

  /// Loads the given ids in parallel, keeping their order and silently
  /// leaving out items that are not displayable stories.
  Future<List<Story>> fetchStories(List<int> ids) async {
    final items = await Future.wait(ids.map(_api.fetchItem));
    return List.unmodifiable(items.nonNulls.map(Story.tryFromJson).nonNulls);
  }

  void dispose() => _api.close();
}
