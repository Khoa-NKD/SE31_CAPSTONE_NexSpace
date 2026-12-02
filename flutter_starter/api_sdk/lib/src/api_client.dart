import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:api_sdk/src/api_config.dart';
import 'package:api_sdk/src/api_exception.dart';

/// Returns the current access token, or `null` when signed out.
/// Called before every request, so a refreshed token is picked up at once.
typedef TokenProvider = FutureOr<String?> Function();

/// JSON-over-HTTP client shared by every API class. It knows nothing about
/// any particular backend: it builds requests, attaches the auth token, and
/// turns every transport, status and decoding failure into an [ApiException].
class ApiClient {
  ApiClient({
    required this._baseUrl,
    http.Client? httpClient,
    this._timeout = ApiConfig.requestTimeout,
    this._tokenProvider,
    this._defaultHeaders = const {},
  }) : _httpClient = httpClient ?? http.Client() {
    _checkBaseUrl(_baseUrl);
  }

  /// Fails fast at startup on a misconfigured URL, and refuses plain HTTP
  /// except for local development hosts, so tokens never travel unencrypted.
  static void _checkBaseUrl(String baseUrl) {
    final uri = Uri.tryParse(baseUrl);
    final isHttps = uri?.scheme == 'https';
    final isLocalHttp =
        uri?.scheme == 'http' && ApiConfig.localHosts.contains(uri?.host);
    if (uri == null || uri.host.isEmpty || !(isHttps || isLocalHttp)) {
      throw ArgumentError.value(
        baseUrl,
        'baseUrl',
        'must be an https:// URL (http:// is allowed only for '
            '${ApiConfig.localHosts.join(', ')})',
      );
    }
  }

  final String _baseUrl;
  final http.Client _httpClient;
  final Duration _timeout;
  final TokenProvider? _tokenProvider;
  final Map<String, String> _defaultHeaders;

  /// Each method returns the decoded JSON body, or `null` for an empty body
  /// (e.g. `204 No Content`) or a literal JSON `null`.
  Future<Object?> getJson(String path, {Map<String, String>? query}) =>
      _request('GET', path, query: query);

  Future<Object?> postJson(
    String path, {
    Object? body,
    Map<String, String>? query,
  }) => _request('POST', path, body: body, query: query);

  Future<Object?> putJson(
    String path, {
    Object? body,
    Map<String, String>? query,
  }) => _request('PUT', path, body: body, query: query);

  Future<Object?> patchJson(
    String path, {
    Object? body,
    Map<String, String>? query,
  }) => _request('PATCH', path, body: body, query: query);

  Future<Object?> deleteJson(
    String path, {
    Object? body,
    Map<String, String>? query,
  }) => _request('DELETE', path, body: body, query: query);

  Future<Object?> _request(
    String method,
    String path, {
    Object? body,
    Map<String, String>? query,
  }) async {
    final request = http.Request(method, _buildUri(path, query))
      ..headers.addAll(await _buildHeaders(hasBody: body != null));
    if (body != null) request.body = jsonEncode(body);

    final response = await _send(request);
    _throwIfNotOk(response, '$method $path');
    return _decode(response, '$method $path');
  }

  Uri _buildUri(String path, Map<String, String>? query) {
    final uri = Uri.parse('$_baseUrl$path');
    if (query == null || query.isEmpty) return uri;
    return uri.replace(queryParameters: {...uri.queryParameters, ...query});
  }

  Future<Map<String, String>> _buildHeaders({required bool hasBody}) async {
    final token = await _tokenProvider?.call();
    return {
      'Accept': 'application/json',
      if (hasBody) 'Content-Type': 'application/json; charset=utf-8',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      ..._defaultHeaders,
    };
  }

  Future<http.Response> _send(http.Request request) async {
    final label = '${request.method} ${request.url.path}';
    try {
      final streamed = await _httpClient.send(request).timeout(_timeout);
      return await http.Response.fromStream(streamed).timeout(_timeout);
    } on TimeoutException {
      throw NetworkException('$label timed out after ${_timeout.inSeconds}s');
    } on http.ClientException catch (error) {
      throw NetworkException('$label failed: ${error.message}');
    } on Exception catch (error) {
      // Transport errors the http package does not wrap (e.g. TLS handshake
      // failures) must still surface as ApiException, never escape raw.
      throw NetworkException('$label failed: $error');
    }
  }

  static void _throwIfNotOk(http.Response response, String label) {
    final status = response.statusCode;
    if (status >= 200 && status < 300) return;

    final body = utf8.decode(response.bodyBytes, allowMalformed: true);
    final message = '$label failed with status $status';
    if (status == 401) {
      throw UnauthorizedException(message, responseBody: body);
    }
    throw HttpStatusException(status, message, responseBody: body);
  }

  static Object? _decode(http.Response response, String label) {
    if (response.bodyBytes.isEmpty) return null;
    try {
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException catch (error) {
      throw ResponseFormatException(
        '$label returned invalid JSON: ${error.message}',
      );
    }
  }

  void close() => _httpClient.close();
}
