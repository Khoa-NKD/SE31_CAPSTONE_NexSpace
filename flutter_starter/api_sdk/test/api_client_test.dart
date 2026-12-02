import 'dart:convert';

import 'package:api_sdk/api_sdk.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

ApiClient _clientReturning(
  Future<http.Response> Function(http.Request request) handler, {
  Duration timeout = const Duration(seconds: 1),
}) {
  return ApiClient(
    baseUrl: 'https://example.test/v0',
    httpClient: MockClient(handler),
    timeout: timeout,
  );
}

void main() {
  group('ApiClient.getJson', () {
    test('requests base url + path and returns decoded JSON', () async {
      late Uri requested;
      final client = _clientReturning((request) async {
        requested = request.url;
        return http.Response('{"ok": true}', 200);
      });

      final json = await client.getJson('/thing.json');

      expect(requested.toString(), 'https://example.test/v0/thing.json');
      expect(json, {'ok': true});
    });

    test('decodes the body as UTF-8 even without a charset header', () async {
      final client = _clientReturning(
        (_) async => http.Response.bytes(utf8.encode('"Tiếng Việt"'), 200),
      );

      expect(await client.getJson('/x'), 'Tiếng Việt');
    });

    test('returns null when the server answers JSON null', () async {
      final client = _clientReturning((_) async => http.Response('null', 200));

      expect(await client.getJson('/x'), isNull);
    });

    test(
      'throws HttpStatusException with the status code on non-2xx',
      () async {
        final client = _clientReturning(
          (_) async => http.Response('oops', 503),
        );

        expect(
          client.getJson('/x'),
          throwsA(
            isA<HttpStatusException>().having(
              (e) => e.statusCode,
              'statusCode',
              503,
            ),
          ),
        );
      },
    );

    test('throws ResponseFormatException when the body is not JSON', () async {
      final client = _clientReturning(
        (_) async => http.Response('<html>', 200),
      );

      expect(client.getJson('/x'), throwsA(isA<ResponseFormatException>()));
    });

    test('throws NetworkException when the connection fails', () async {
      final client = _clientReturning(
        (_) async => throw http.ClientException('offline'),
      );

      expect(
        client.getJson('/x'),
        throwsA(
          isA<NetworkException>().having(
            (e) => e.message,
            'message',
            contains('offline'),
          ),
        ),
      );
    });

    test('wraps unexpected transport exceptions in NetworkException', () async {
      final client = _clientReturning(
        (_) async => throw const FormatException('TLS handshake failed'),
      );

      expect(client.getJson('/x'), throwsA(isA<NetworkException>()));
    });

    test('throws NetworkException when the request times out', () async {
      final client = _clientReturning(
        (_) => Future.delayed(
          const Duration(milliseconds: 200),
          () => http.Response('[]', 200),
        ),
        timeout: const Duration(milliseconds: 10),
      );

      expect(client.getJson('/x'), throwsA(isA<NetworkException>()));
    });
  });

  test('ApiException.toString includes the type and message', () {
    expect(const NetworkException('boom').toString(), 'NetworkException: boom');
  });
}
