import 'dart:developer' as developer;

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:network/network.dart';

/// Lưu trữ access token an toàn trên Keychain (iOS) / Encrypted storage (Android).
class SecureTokenStore implements TokenStore {
  SecureTokenStore({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const _accessTokenKey = 'access_token';

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read() async {
    try {
      return await _storage.read(key: _accessTokenKey);
    } on PlatformException catch (error) {
      developer.log(
        'Access token unreadable, clearing it',
        name: 'SecureTokenStore',
        error: error,
      );
      await clear();
      return null;
    }
  }

  @override
  Future<void> write(String token) {
    if (token.isEmpty) {
      throw ArgumentError.value(token, 'token', 'must not be empty');
    }
    return _storage.write(key: _accessTokenKey, value: token);
  }

  @override
  Future<void> clear() => _storage.delete(key: _accessTokenKey);
}
