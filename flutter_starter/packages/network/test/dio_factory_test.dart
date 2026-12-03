import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockTokenStore extends Mock implements TokenStore {}

void main() {
  late _MockTokenStore tokenStore;

  setUp(() => tokenStore = _MockTokenStore());

  test('validateBaseUrl allows https and local dev http hosts only', () {
    expect(() => validateBaseUrl('https://api.nexspace.vn'), returnsNormally);
    expect(() => validateBaseUrl('http://10.0.2.2:8080'), returnsNormally);
    expect(() => validateBaseUrl('http://localhost:8080'), returnsNormally);
    expect(() => validateBaseUrl('http://127.0.0.1:8080'), returnsNormally);

    expect(
      () => validateBaseUrl('http://api.nexspace.vn'),
      throwsArgumentError,
    );
    expect(() => validateBaseUrl('ftp://api.nexspace.vn'), throwsArgumentError);
  });

  test('createDio attaches AuthInterceptor', () {
    final dio = createDio(
      baseUrl: 'http://10.0.2.2:8080',
      tokenStore: tokenStore,
    );

    expect(dio.options.baseUrl, 'http://10.0.2.2:8080');
    expect(dio.interceptors.whereType<AuthInterceptor>(), hasLength(1));
  });
}
