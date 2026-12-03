import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';

class AuthSessionController implements SessionReader, SessionUpdater {
  final _controller = StreamController<SessionSnapshot>.broadcast();
  SessionSnapshot _current = const SessionSnapshot();

  @override
  SessionSnapshot get current => _current;

  @override
  Stream<SessionSnapshot> get changes => _controller.stream;

  @override
  bool get isAuthenticated => _current.isAuthenticated;

  @override
  String? get userId => _current.userId;

  @override
  String? get role => _current.role;

  void setSession(AuthSession? session) {
    _current = session == null
        ? const SessionSnapshot()
        : SessionSnapshot(
            userId: session.user.id.toString(),
            role: session.user.role.name.toUpperCase(),
            email: session.user.email,
            fullName: session.user.fullName,
            avatar: session.user.avatar,
          );
    _controller.add(_current);
  }

  @override
  void syncUser({
    String? email,
    String? fullName,
    String? avatar,
    String? role,
  }) {
    if (!_current.isAuthenticated) return;
    _current = SessionSnapshot(
      userId: _current.userId,
      role: role ?? _current.role,
      email: email ?? _current.email,
      fullName: fullName ?? _current.fullName,
      avatar: avatar ?? _current.avatar,
    );
    _controller.add(_current);
  }

  @override
  Future<void> clearSession() async {
    _current = const SessionSnapshot();
    _controller.add(_current);
  }

  Future<void> dispose() => _controller.close();
}
