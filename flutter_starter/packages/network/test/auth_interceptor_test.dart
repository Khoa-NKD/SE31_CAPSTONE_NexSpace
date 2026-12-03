import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockTokenStore extends Mock implements TokenStore {}

class _FakeRequestHandler extends RequestInterceptorHandler {
  RequestOptions? passedOptions;

  @override
  void next(RequestOptions requestOptions) {
    passedOptions = requestOptions;
  }
}

class _FakeErrorHandler extends ErrorInterceptorHandler {
  DioException? passedError;

  @override
  void next(DioException err) {
    passedError = err;
  }
}

void main() {
  late _MockTokenStore tokenStore;

  setUp(() {
    tokenStore = _MockTokenStore();
    when(() => tokenStore.clear()).thenAnswer((_) async {});
  });

  test('onRequest attaches Bearer token when present', () async {
    when(() => tokenStore.read()).thenAnswer((_) async => 'abc-token');
    final interceptor = AuthInterceptor(tokenStore);
    final options = RequestOptions(path: '/api/users/me');
    final handler = _FakeRequestHandler();

    await interceptor.onRequest(options, handler);

    expect(handler.passedOptions?.headers['Authorization'], 'Bearer abc-token');
  });

  test(
    'onError clears token and triggers callback on 401 with auth header',
    () async {
      var unauthorizedCalled = 0;
      final interceptor = AuthInterceptor(
        tokenStore,
        onUnauthorized: () => unauthorizedCalled++,
      );
      final options = RequestOptions(
        path: '/api/users/me',
        headers: {'Authorization': 'Bearer expired-token'},
      );
      final err = DioException(
        requestOptions: options,
        response: Response(requestOptions: options, statusCode: 401),
      );
      final handler = _FakeErrorHandler();

      await interceptor.onError(err, handler);

      verify(() => tokenStore.clear()).called(1);
      expect(unauthorizedCalled, 1);
      expect(handler.passedError, same(err));
    },
  );

  test('onError does not clear token on 401 without auth header', () async {
    var unauthorizedCalled = 0;
    final interceptor = AuthInterceptor(
      tokenStore,
      onUnauthorized: () => unauthorizedCalled++,
    );
    final options = RequestOptions(path: '/api/auth/login');
    final err = DioException(
      requestOptions: options,
      response: Response(requestOptions: options, statusCode: 401),
    );
    final handler = _FakeErrorHandler();

    await interceptor.onError(err, handler);

    verifyNever(() => tokenStore.clear());
    expect(unauthorizedCalled, 0);
  });
}
