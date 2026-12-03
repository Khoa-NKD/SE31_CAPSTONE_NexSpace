import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:network/src/auth_interceptor.dart';

const Set<String> localDevelopmentHosts = {
  'localhost',
  '127.0.0.1',
  '10.0.2.2',
};

/// Chặn plain HTTP cho non-local host để token không bị gửi dạng chưa mã hoá.
void validateBaseUrl(String baseUrl) {
  final uri = Uri.tryParse(baseUrl);
  final isHttps = uri?.scheme == 'https';
  final isLocalHttp =
      uri?.scheme == 'http' && localDevelopmentHosts.contains(uri?.host);
  if (uri == null || uri.host.isEmpty || !(isHttps || isLocalHttp)) {
    throw ArgumentError.value(
      baseUrl,
      'baseUrl',
      'must be an https:// URL (http:// is allowed only for '
          '${localDevelopmentHosts.join(', ')})',
    );
  }
}

/// Một Dio duy nhất cho cả app; baseUrl đến từ Env của app, không hard-code trong @RestApi.
Dio createDio({
  required String baseUrl,
  required TokenStore tokenStore,
  UnauthorizedCallback? onUnauthorized,
  HttpClientAdapter? httpClientAdapter,
}) {
  validateBaseUrl(baseUrl);

  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: const {'Accept': 'application/json'},
    ),
  );

  if (httpClientAdapter != null) {
    dio.httpClientAdapter = httpClientAdapter;
  }

  dio.interceptors.add(
    AuthInterceptor(tokenStore, onUnauthorized: onUnauthorized),
  );
  if (kDebugMode) {
    // requestHeader: false để không bao giờ log Authorization header hoặc token.
    dio.interceptors.add(
      LogInterceptor(
        requestHeader: false,
        requestBody: true,
        responseBody: true,
      ),
    );
  }
  return dio;
}
