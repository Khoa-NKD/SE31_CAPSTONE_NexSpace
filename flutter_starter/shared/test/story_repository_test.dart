import 'package:api_sdk/api_sdk.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared/shared.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

class _MockHackerNewsApi extends Mock implements HackerNewsApi {}

void main() {
  late _MockHackerNewsApi api;
  late StoryRepository repository;

  setUp(() {
    api = _MockHackerNewsApi();
    repository = StoryRepository(api: api);
  });

  test('fetchTopStoryIds delegates to the API', () async {
    when(api.fetchTopStoryIds).thenAnswer((_) async => [5, 4]);

    expect(await repository.fetchTopStoryIds(), [5, 4]);
  });

  test('fetchStories keeps the requested order', () async {
    when(() => api.fetchItem(any())).thenAnswer((call) async {
      return storyJson(call.positionalArguments.first as int);
    });

    final stories = await repository.fetchStories([3, 1, 2]);

    expect(stories.map((s) => s.id), [3, 1, 2]);
  });

  test('fetchStories leaves out missing and non-displayable items', () async {
    when(() => api.fetchItem(1)).thenAnswer((_) async => storyJson(1));
    when(() => api.fetchItem(2)).thenAnswer((_) async => null);
    when(() => api.fetchItem(3))
        .thenAnswer((_) async => storyJson(3, overrides: {'dead': true}));

    final stories = await repository.fetchStories([1, 2, 3]);

    expect(stories, [story(1)]);
  });

  test('fetchStories propagates ApiException', () async {
    when(() => api.fetchItem(any()))
        .thenThrow(const NetworkException('offline'));

    expect(repository.fetchStories([1]), throwsA(isA<NetworkException>()));
  });

  test('dispose closes the API', () {
    repository.dispose();

    verify(api.close).called(1);
  });
}
