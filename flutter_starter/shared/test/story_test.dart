import 'package:shared/shared.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

void main() {
  group('Story.tryFromJson', () {
    test('maps every field of a valid payload', () {
      final result = Story.tryFromJson(storyJson(3));

      expect(
        result,
        Story(
          id: 3,
          title: 'Story 3',
          author: 'author3',
          score: 30,
          commentCount: 3,
          publishedAt: DateTime.utc(2023, 11, 14, 22, 13, 20),
          url: Uri.parse('https://www.example.com/3'),
        ),
      );
    });

    test('uses safe defaults for optional fields', () {
      final result = Story.tryFromJson({'id': 1, 'title': 'Ask HN', 'time': 0});

      expect(result?.author, '');
      expect(result?.score, 0);
      expect(result?.commentCount, 0);
      expect(result?.url, isNull);
    });

    for (final (reason, overrides) in [
      ('deleted', {'deleted': true}),
      ('dead', {'dead': true}),
      ('missing id', {'id': null}),
      ('empty title', {'title': ''}),
      ('non-string title', {'title': 42}),
      ('missing time', {'time': null}),
      ('negative time', {'time': -1}),
      ('time beyond DateTime range', {'time': 9000000000000}),
    ]) {
      test('returns null when the item is $reason', () {
        expect(Story.tryFromJson(storyJson(1, overrides: overrides)), isNull);
      });
    }

    test('drops urls that are not absolute links', () {
      final result = Story.tryFromJson(
        storyJson(1, overrides: {'url': 'not a url'}),
      );

      expect(result?.url, isNull);
    });

    test('ignores wrongly typed optional fields', () {
      final result = Story.tryFromJson(
        storyJson(
          1,
          overrides: {'by': 5, 'score': '10', 'descendants': 'many', 'url': 7},
        ),
      );

      expect(result?.author, '');
      expect(result?.score, 0);
      expect(result?.commentCount, 0);
      expect(result?.url, isNull);
    });
  });

  test('domain strips the leading www.', () {
    expect(story(1).domain, 'example.com');
  });

  test('domain is null for text posts', () {
    final textPost = Story.tryFromJson(storyJson(1, overrides: {'url': null}));

    expect(textPost?.domain, isNull);
  });

  test('discussionUrl points to the Hacker News item page', () {
    expect(
      story(9).discussionUrl.toString(),
      'https://news.ycombinator.com/item?id=9',
    );
  });
}
