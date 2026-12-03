import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract interface class GoogleIdentityProvider {
  Future<String?> obtainIdToken();
  Future<void> signOut();
}

class GoogleSignInCancelledException implements Exception {
  const GoogleSignInCancelledException();
}

class GoogleIdentityProviderImpl implements GoogleIdentityProvider {
  GoogleIdentityProviderImpl({required String serverClientId})
    : _serverClientId = serverClientId.trim();

  final String _serverClientId;
  bool _initialized = false;

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    await GoogleSignIn.instance.initialize(
      clientId: kIsWeb && _serverClientId.isNotEmpty ? _serverClientId : null,
      serverClientId: !kIsWeb && _serverClientId.isNotEmpty
          ? _serverClientId
          : null,
    );
    _initialized = true;
  }

  @override
  Future<String?> obtainIdToken() async {
    if (_serverClientId.isEmpty) {
      throw StateError('GOOGLE_SERVER_CLIENT_ID chưa được cấu hình');
    }
    await _ensureInitialized();
    try {
      if (!GoogleSignIn.instance.supportsAuthenticate()) {
        final account = await GoogleSignIn.instance
            .attemptLightweightAuthentication();
        return account?.authentication.idToken;
      }
      final account = await GoogleSignIn.instance.authenticate();
      return account.authentication.idToken;
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) {
        throw const GoogleSignInCancelledException();
      }
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    if (!_initialized) return;
    await GoogleSignIn.instance.signOut();
  }
}
