import 'dart:developer' as developer;

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Where the access token lives. Pass [readAccessToken] to `ApiClient` as its
/// `tokenProvider`; call [saveAccessToken] after login and [clear] on logout
/// or when the API throws `UnauthorizedException`.
abstract interface class TokenStorage {
  Future<String?> readAccessToken();
  Future<void> saveAccessToken(String token);
  Future<void> clear();
}

/// Keychain on iOS, encrypted storage on Android. Never SharedPreferences.
class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const _accessTokenKey = 'access_token';

  final FlutterSecureStorage _storage;

  @override
  Future<String?> readAccessToken() async {
    try {
      return await _storage.read(key: _accessTokenKey);
    } on PlatformException catch (error) {
      // An unreadable entry (e.g. Android keystore reset after a backup
      // restore) means the token is gone: drop it and act as signed out.
      developer.log(
        'Access token unreadable, clearing it',
        name: 'SecureTokenStorage',
        error: error,
      );
      await clear();
      return null;
    }
  }

  @override
  Future<void> saveAccessToken(String token) {
    if (token.isEmpty) {
      throw ArgumentError.value(token, 'token', 'must not be empty');
    }
    return _storage.write(key: _accessTokenKey, value: token);
  }

  @override
  Future<void> clear() => _storage.delete(key: _accessTokenKey);
}
