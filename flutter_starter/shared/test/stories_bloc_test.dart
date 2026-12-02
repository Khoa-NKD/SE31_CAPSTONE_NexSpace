import 'package:api_sdk/api_sdk.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared/shared.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

class _MockStoryRepository extends Mock implements StoryRepository {}

const _pageSize = 2;
const _ids = [1, 2, 3, 4, 5];

void main() {
  late _MockStoryRepository repository;

  setUpAll(() => registerFallbackValue(<int>[]));

  setUp(() {
    repository = _MockStoryRepository();
    when(repository.fetchTopStoryIds).thenAnswer((_) async => _ids);
    when(() => repository.fetchStories(any())).thenAnswer((call) async {
      final ids = call.positionalArguments.first as List<int>;
      return ids.map(story).toList();
    });
  });

  StoriesBloc build() =>
      StoriesBloc(repository: repository, pageSize: _pageSize);

  final firstPage = StoriesState(
    status: StoriesStatus.success,
    storyIds: _ids,
    stories: [story(1), story(2)],
    nextIndex: 2,
  );

  test('starts in the initial state', () {
    expect(build().state, const StoriesState());
  });

  group('StoriesRequested', () {
    blocTest<StoriesBloc, StoriesState>(
      'emits loading then the first page',
      build: build,
      act: (bloc) => bloc.add(const StoriesRequested()),
      expect: () => [
        const StoriesState(status: StoriesStatus.loading),
        firstPage,
      ],
      verify: (_) => verify(() => repository.fetchStories([1, 2])).called(1),
    );

    for (final (exception, error) in [
      (const NetworkException('offline'), StoriesError.network),
      (const HttpStatusException(500, 'down'), StoriesError.server),
      (const ResponseFormatException('bad'), StoriesError.invalidData),
    ]) {
      blocTest<StoriesBloc, StoriesState>(
        'emits failure with $error on ${exception.runtimeType}',
        setUp: () => when(repository.fetchTopStoryIds).thenThrow(exception),
        build: build,
        act: (bloc) => bloc.add(const StoriesRequested()),
        expect: () => [
          const StoriesState(status: StoriesStatus.loading),
          StoriesState(status: StoriesStatus.failure, error: error),
        ],
      );
    }

    blocTest<StoriesBloc, StoriesState>(
      'keeps current stories visible while refreshing',
      build: build,
      seed: () => firstPage.copyWith(error: () => StoriesError.network),
      act: (bloc) => bloc.add(const StoriesRequested()),
      expect: () => [
        firstPage.copyWith(status: StoriesStatus.loading),
        firstPage,
      ],
    );

    blocTest<StoriesBloc, StoriesState>(
      'a failed refresh keeps the list usable and pagination still works',
      setUp: () =>
          when(repository.fetchTopStoryIds)
              .thenThrow(const NetworkException('offline')),
      build: build,
      seed: () => firstPage,
      act: (bloc) async {
        bloc.add(const StoriesRequested());
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StoriesNextPageRequested());
      },
      expect: () => [
        firstPage.copyWith(status: StoriesStatus.loading),
        firstPage.copyWith(error: () => StoriesError.network),
        firstPage.copyWith(isLoadingMore: true),
        firstPage.copyWith(
          stories: [story(1), story(2), story(3), story(4)],
          nextIndex: 4,
        ),
      ],
    );
  });

  group('overlapping requests', () {
    blocTest<StoriesBloc, StoriesState>(
      'a refresh sent while a page is loading is ignored, not interleaved',
      setUp: () => when(() => repository.fetchStories(any())).thenAnswer(
        (_) => Future.delayed(
          const Duration(milliseconds: 50),
          () => [story(3), story(4)],
        ),
      ),
      build: build,
      seed: () => firstPage,
      act: (bloc) => bloc
        ..add(const StoriesNextPageRequested())
        ..add(const StoriesRequested()),
      wait: const Duration(milliseconds: 150),
      expect: () => [
        firstPage.copyWith(isLoadingMore: true),
        firstPage.copyWith(
          stories: [story(1), story(2), story(3), story(4)],
          nextIndex: 4,
        ),
      ],
      verify: (_) => verifyNever(repository.fetchTopStoryIds),
    );
  });

  group('StoriesNextPageRequested', () {
    blocTest<StoriesBloc, StoriesState>(
      'appends the next page',
      build: build,
      seed: () => firstPage,
      act: (bloc) => bloc.add(const StoriesNextPageRequested()),
      expect: () => [
        firstPage.copyWith(isLoadingMore: true),
        firstPage.copyWith(
          stories: [story(1), story(2), story(3), story(4)],
          nextIndex: 4,
        ),
      ],
    );

    blocTest<StoriesBloc, StoriesState>(
      'loads a shorter last page and then reports the end',
      build: build,
      seed: () => firstPage.copyWith(nextIndex: 4),
      act: (bloc) => bloc.add(const StoriesNextPageRequested()),
      verify: (bloc) {
        expect(bloc.state.nextIndex, 5);
        expect(bloc.state.hasReachedEnd, isTrue);
        verify(() => repository.fetchStories([5])).called(1);
      },
    );

    blocTest<StoriesBloc, StoriesState>(
      'does nothing when every story is loaded',
      build: build,
      seed: () => firstPage.copyWith(nextIndex: _ids.length),
      act: (bloc) => bloc.add(const StoriesNextPageRequested()),
      expect: () => <StoriesState>[],
    );

    blocTest<StoriesBloc, StoriesState>(
      'does nothing before the first page has loaded',
      build: build,
      act: (bloc) => bloc.add(const StoriesNextPageRequested()),
      expect: () => <StoriesState>[],
    );

    blocTest<StoriesBloc, StoriesState>(
      'keeps loaded stories and sets the error when the page fails',
      setUp: () =>
          when(() => repository.fetchStories(any()))
              .thenThrow(const NetworkException('offline')),
      build: build,
      seed: () => firstPage,
      act: (bloc) => bloc.add(const StoriesNextPageRequested()),
      expect: () => [
        firstPage.copyWith(isLoadingMore: true),
        firstPage.copyWith(error: () => StoriesError.network),
      ],
    );

    blocTest<StoriesBloc, StoriesState>(
      'ignores repeated requests while a page is loading',
      setUp: () => when(() => repository.fetchStories(any())).thenAnswer(
        (_) =>
            Future.delayed(const Duration(milliseconds: 50), () => [story(3)]),
      ),
      build: build,
      seed: () => firstPage,
      wait: const Duration(milliseconds: 100),
      act: (bloc) => bloc
        ..add(const StoriesNextPageRequested())
        ..add(const StoriesNextPageRequested()),
      verify: (_) => verify(() => repository.fetchStories(any())).called(1),
    );
  });
}
