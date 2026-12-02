import 'package:api_sdk/api_sdk.dart';
import 'package:app/src/app.dart';
import 'package:app/src/config/app_strings.dart';
import 'package:app/src/routes/app_router.dart';
import 'package:app/src/screens/story_detail/story_detail_screen.dart';
import 'package:app/src/services/token_storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared/shared.dart';

class _MockStoryRepository extends Mock implements StoryRepository {}

class _MockApiClient extends Mock implements ApiClient {}

class _MockTokenStorage extends Mock implements TokenStorage {}

Story _story(int id, {String? url = 'https://example.com/a'}) => Story(
  id: id,
  title: 'Story $id',
  author: 'author$id',
  score: id * 10,
  commentCount: id,
  publishedAt: DateTime.now().toUtc().subtract(const Duration(hours: 2)),
  url: url == null ? null : Uri.parse(url),
);

void main() {
  late _MockStoryRepository repository;

  setUpAll(() => registerFallbackValue(<int>[]));

  setUp(() {
    repository = _MockStoryRepository();
    when(repository.fetchTopStoryIds).thenAnswer((_) async => [1, 2]);
    when(() => repository.fetchStories(any()))
        .thenAnswer((_) async => [_story(1), _story(2)]);
  });

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(
      App(
        storyRepository: repository,
        apiClient: _MockApiClient(),
        tokenStorage: _MockTokenStorage(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the ranked top stories', (tester) async {
    await pumpApp(tester);

    expect(find.text(AppStrings.homeTitle), findsOneWidget);
    expect(find.text('Story 1'), findsOneWidget);
    expect(find.text('Story 2'), findsOneWidget);
    expect(
      find.textContaining('10 điểm · author1 · 2 giờ trước'),
      findsOneWidget,
    );
  });

  testWidgets('opens the detail screen when a story is tapped', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Story 2'));
    await tester.pumpAndSettle();

    expect(find.byType(StoryDetailScreen), findsOneWidget);
    expect(find.text('https://example.com/a'), findsOneWidget);
    expect(find.text('https://news.ycombinator.com/item?id=2'), findsOneWidget);
  });

  testWidgets('shows an error with retry, and retry reloads', (tester) async {
    when(repository.fetchTopStoryIds)
        .thenThrow(const NetworkException('offline'));
    await pumpApp(tester);

    expect(
      find.text(AppStrings.forError(StoriesError.network)),
      findsOneWidget,
    );

    when(repository.fetchTopStoryIds).thenAnswer((_) async => [1, 2]);
    await tester.tap(find.text(AppStrings.retry));
    await tester.pumpAndSettle();

    expect(find.text('Story 1'), findsOneWidget);
  });

  testWidgets('shows an empty message when there are no stories', (
    tester,
  ) async {
    when(repository.fetchTopStoryIds).thenAnswer((_) async => []);
    when(() => repository.fetchStories(any())).thenAnswer((_) async => []);
    await pumpApp(tester);

    expect(find.text(AppStrings.noStories), findsOneWidget);
  });

  testWidgets('load more button fetches the next page', (tester) async {
    when(repository.fetchTopStoryIds)
        .thenAnswer((_) async => List.generate(25, (i) => i + 1));
    when(() => repository.fetchStories(any())).thenAnswer((call) async {
      final ids = call.positionalArguments.first as List<int>;
      return ids.map(_story).toList();
    });
    await tester.binding.setSurfaceSize(const Size(400, 6000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await pumpApp(tester);

    await tester.tap(find.text(AppStrings.loadMore));
    await tester.pumpAndSettle();

    expect(find.text('Story 25'), findsOneWidget);
    expect(find.text(AppStrings.loadMore), findsNothing);
  });

  testWidgets('shows a snackbar when the next page fails', (tester) async {
    when(repository.fetchTopStoryIds)
        .thenAnswer((_) async => List.generate(25, (i) => i + 1));
    var calls = 0;
    when(() => repository.fetchStories(any())).thenAnswer((call) async {
      if (++calls > 1) throw const HttpStatusException(500, 'down');
      final ids = call.positionalArguments.first as List<int>;
      return ids.map(_story).toList();
    });
    await tester.binding.setSurfaceSize(const Size(400, 6000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await pumpApp(tester);

    await tester.tap(find.text(AppStrings.loadMore));
    await tester.pump();
    await tester.pump();

    expect(find.text(AppStrings.forError(StoriesError.server)), findsOneWidget);
    expect(find.text('Story 1'), findsOneWidget);
  });

  testWidgets('scrolling near the end loads the next page', (tester) async {
    when(repository.fetchTopStoryIds)
        .thenAnswer((_) async => List.generate(25, (i) => i + 1));
    when(() => repository.fetchStories(any())).thenAnswer((call) async {
      final ids = call.positionalArguments.first as List<int>;
      return ids.map(_story).toList();
    });
    await pumpApp(tester);

    await tester.fling(find.byType(ListView), const Offset(0, -3000), 3000);
    await tester.pumpAndSettle();

    verify(() => repository.fetchStories(any())).called(2);
    await tester.scrollUntilVisible(find.text('Story 25'), 300);
    expect(find.text('Story 25'), findsOneWidget);
  });

  testWidgets('pull to refresh reloads the top stories', (tester) async {
    await pumpApp(tester);

    await tester.fling(find.text('Story 1'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();

    verify(repository.fetchTopStoryIds).called(2);
    expect(find.text('Story 1'), findsOneWidget);
  });

  testWidgets('offers load more when page 1 was entirely filtered out', (
    tester,
  ) async {
    when(repository.fetchTopStoryIds)
        .thenAnswer((_) async => List.generate(25, (i) => i + 1));
    var calls = 0;
    when(() => repository.fetchStories(any())).thenAnswer((call) async {
      if (++calls == 1) return [];
      final ids = call.positionalArguments.first as List<int>;
      return ids.map(_story).toList();
    });
    await pumpApp(tester);

    expect(find.text(AppStrings.noStories), findsNothing);
    await tester.tap(find.text(AppStrings.loadMore));
    await tester.pumpAndSettle();

    expect(find.text('Story 21'), findsOneWidget);
  });

  testWidgets('text posts say there is no external link', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: StoryDetailScreen(story: _story(3, url: null))),
    );

    expect(find.text(AppStrings.textPost), findsOneWidget);
  });

  testWidgets('copy button confirms with a snackbar', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map<Object?, Object?>)['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(home: StoryDetailScreen(story: _story(3))),
    );

    await tester.tap(find.byTooltip(AppStrings.copyLink).first);
    await tester.pumpAndSettle();

    expect(copied, 'https://example.com/a');
    expect(find.text(AppStrings.linkCopied), findsOneWidget);
  });

  testWidgets('unknown routes show a not-found page', (tester) async {
    // initialRoute '/nope' also builds '/' underneath, so the repository is needed.
    await tester.pumpWidget(
      RepositoryProvider<StoryRepository>.value(
        value: repository,
        child: const MaterialApp(
          onGenerateRoute: AppRouter.onGenerateRoute,
          initialRoute: '/nope',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.pageNotFound), findsOneWidget);
  });
}
