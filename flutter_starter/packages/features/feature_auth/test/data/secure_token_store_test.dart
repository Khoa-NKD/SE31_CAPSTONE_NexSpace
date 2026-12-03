import 'package:feature_auth/src/data/local/secure_token_store.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  late _MockSecureStorage storage;
  late SecureTokenStore tokens;

  setUp(() {
    storage = _MockSecureStorage();
    tokens = SecureTokenStore(storage: storage);
    when(() => storage.delete(key: any(named: 'key'))).thenAnswer((_) async {});
    when(
      () => storage.write(
        key: any(named: 'key'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((_) async {});
  });

  test('reads the stored access token', () async {
    when(
      () => storage.read(key: 'access_token'),
    ).thenAnswer((_) async => 'abc');

    expect(await tokens.read(), 'abc');
  });

  test('returns null and clears an unreadable token', () async {
    when(
      () => storage.read(key: 'access_token'),
    ).thenThrow(PlatformException(code: 'keystore'));

    expect(await tokens.read(), isNull);
    verify(() => storage.delete(key: 'access_token')).called(1);
  });

  test('writes the access token', () async {
    await tokens.write('xyz');

    verify(() => storage.write(key: 'access_token', value: 'xyz')).called(1);
  });

  test('rejects an empty token', () {
    expect(() => tokens.write(''), throwsArgumentError);
    verifyNever(
      () => storage.write(
        key: any(named: 'key'),
        value: any(named: 'value'),
      ),
    );
  });

  test('clear deletes the access token', () async {
    await tokens.clear();

    verify(() => storage.delete(key: 'access_token')).called(1);
  });
}
