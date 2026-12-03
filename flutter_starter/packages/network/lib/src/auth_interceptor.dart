import 'dart:async';

import 'package:dio/dio.dart';

/// Lưu trữ và cung cấp access token. feature_auth cài đặt và đăng ký vào getIt.
abstract interface class TokenStore {
  Future<String?> read();
  Future<void> write(String token);
  Future<void> clear();
}

typedef UnauthorizedCallback = FutureOr<void> Function();

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenStore, {this.onUnauthorized});

  final TokenStore _tokenStore;
  final UnauthorizedCallback? onUnauthorized;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenStore.read();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final hadAuthHeader = err.requestOptions.headers.containsKey(
      'Authorization',
    );
    if (err.response?.statusCode == 401 && hadAuthHeader) {
      await _tokenStore.clear();
      await onUnauthorized?.call();
    }
    handler.next(err);
  }
}
