import 'package:api_sdk/api_sdk.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

HackerNewsApi _apiServing(Map<String, String> bodiesByPath) {
  final httpClient = MockClient((request) async {
    final path = request.url.path.replaceFirst('/v0', '');
    final body = bodiesByPath[path];
    return body == null
        ? http.Response('not found', 404)
        : http.Response(body, 200);
  });
  return HackerNewsApi(
    client: ApiClient(
      baseUrl: ApiConfig.hackerNewsBaseUrl,
      httpClient: httpClient,
    ),
  );
}

void main() {
  group('fetchTopStoryIds', () {
    test('returns the ids in order and skips non-integers', () async {
      final api = _apiServing({'/topstories.json': '[3, 1, "x", 2]'});

      expect(await api.fetchTopStoryIds(), [3, 1, 2]);
    });

    test('returns an unmodifiable list', () async {
      final api = _apiServing({'/topstories.json': '[1]'});

      final ids = await api.fetchTopStoryIds();

      expect(() => ids.add(2), throwsUnsupportedError);
    });

    test(
      'throws ResponseFormatException when the body is not a list',
      () async {
        final api = _apiServing({'/topstories.json': '{"ids": []}'});

        expect(api.fetchTopStoryIds(), throwsA(isA<ResponseFormatException>()));
      },
    );
  });

  group('fetchItem', () {
    test('returns the item JSON object', () async {
      final api = _apiServing({'/item/7.json': '{"id": 7, "title": "Hi"}'});

      expect(await api.fetchItem(7), {'id': 7, 'title': 'Hi'});
    });

    test('returns null when the item does not exist', () async {
      final api = _apiServing({'/item/7.json': 'null'});

      expect(await api.fetchItem(7), isNull);
    });

    test(
      'throws ResponseFormatException when the body is not an object',
      () async {
        final api = _apiServing({'/item/7.json': '[1, 2]'});

        expect(api.fetchItem(7), throwsA(isA<ResponseFormatException>()));
      },
    );

    test('propagates HttpStatusException from the client', () async {
      final api = _apiServing({});

      expect(api.fetchItem(7), throwsA(isA<HttpStatusException>()));
    });
  });
}
