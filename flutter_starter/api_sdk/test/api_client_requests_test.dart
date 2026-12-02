import 'dart:convert';

import 'package:api_sdk/api_sdk.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

/// Records the last request and answers with [status] / [body].
class _Recorder {
  http.Request? last;

  ApiClient client({
    int status = 200,
    String body = '{}',
    TokenProvider? tokenProvider,
    Map<String, String> defaultHeaders = const {},
  }) {
    return ApiClient(
      baseUrl: 'https://api.example.test/v1',
      tokenProvider: tokenProvider,
      defaultHeaders: defaultHeaders,
      httpClient: MockClient((request) async {
        last = request;
        return http.Response(body, status);
      }),
    );
  }
}

void main() {
  late _Recorder recorder;

  setUp(() => recorder = _Recorder());

  group('HTTP methods', () {
    test('postJson sends the body as JSON with a content type', () async {
      final client = recorder.client(body: '{"id": 1}');

      final result = await client.postJson('/users', body: {'name': 'Ân'});

      final request = recorder.last!;
      expect(request.method, 'POST');
      expect(request.url.toString(), 'https://api.example.test/v1/users');
      expect(request.headers['Content-Type'], startsWith('application/json'));
      expect(jsonDecode(request.body), {'name': 'Ân'});
      expect(result, {'id': 1});
    });

    for (final (method, call) in [
      ('PUT', (ApiClient c) => c.putJson('/users/1', body: {'a': 1})),
      ('PATCH', (ApiClient c) => c.patchJson('/users/1', body: {'a': 1})),
      ('DELETE', (ApiClient c) => c.deleteJson('/users/1')),
    ]) {
      test('${method.toLowerCase()}Json uses $method', () async {
        await call(recorder.client());

        expect(recorder.last!.method, method);
        expect(recorder.last!.url.path, '/v1/users/1');
      });
    }

    test('GET without a body sends no content type', () async {
      await recorder.client().getJson('/users');

      expect(recorder.last!.headers.containsKey('Content-Type'), isFalse);
    });

    test('adds and encodes query parameters', () async {
      await recorder.client().getJson(
        '/search',
        query: {'q': 'xin chào', 'page': '2'},
      );

      final url = recorder.last!.url;
      expect(url.queryParameters, {'q': 'xin chào', 'page': '2'});
      expect(url.toString(), contains('q=xin+ch%C3%A0o'));
    });

    test('returns null for an empty body such as 204', () async {
      final client = recorder.client(status: 204, body: '');

      expect(await client.deleteJson('/users/1'), isNull);
    });
  });

  group('headers', () {
    test('attaches the bearer token when one is available', () async {
      final client = recorder.client(tokenProvider: () async => 'tok123');

      await client.getJson('/me');

      expect(recorder.last!.headers['Authorization'], 'Bearer tok123');
    });

    test('sends no Authorization header when signed out', () async {
      for (final token in [null, '']) {
        await recorder.client(tokenProvider: () => token).getJson('/me');

        expect(recorder.last!.headers.containsKey('Authorization'), isFalse);
      }
    });

    test('reads the token again on every request', () async {
      var token = 'old';
      final client = recorder.client(tokenProvider: () => token);

      await client.getJson('/a');
      token = 'new';
      await client.getJson('/b');

      expect(recorder.last!.headers['Authorization'], 'Bearer new');
    });

    test('includes default headers', () async {
      await recorder
          .client(defaultHeaders: {'X-App-Version': '1.0.0'})
          .getJson('/x');

      expect(recorder.last!.headers['X-App-Version'], '1.0.0');
    });
  });

  group('errors', () {
    test('401 throws UnauthorizedException with the body', () async {
      final client = recorder.client(status: 401, body: '{"error":"expired"}');

      expect(
        client.getJson('/me'),
        throwsA(
          isA<UnauthorizedException>()
              .having((e) => e.statusCode, 'statusCode', 401)
              .having((e) => e.responseBody, 'body', '{"error":"expired"}'),
        ),
      );
    });

    test('other statuses keep the response body for validation errors', () {
      final client = recorder.client(status: 422, body: '{"name":"required"}');

      expect(
        client.postJson('/users', body: {}),
        throwsA(
          isA<HttpStatusException>()
              .having((e) => e.statusCode, 'statusCode', 422)
              .having((e) => e.responseBody, 'body', '{"name":"required"}'),
        ),
      );
    });
  });

  group('base URL validation', () {
    for (final url in [
      'https://api.example.com',
      'http://localhost:3000',
      'http://10.0.2.2:3000',
      'http://127.0.0.1:8080/api',
    ]) {
      test('accepts $url', () {
        expect(() => ApiClient(baseUrl: url), returnsNormally);
      });
    }

    for (final url in [
      'http://api.example.com',
      'ftp://example.com',
      'not a url',
      '',
    ]) {
      test('rejects "$url"', () {
        expect(() => ApiClient(baseUrl: url), throwsArgumentError);
      });
    }
  });
}
