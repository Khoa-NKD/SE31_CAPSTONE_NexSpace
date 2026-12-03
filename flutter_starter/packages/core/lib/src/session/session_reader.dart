final class SessionSnapshot {
  const SessionSnapshot({
    this.userId,
    this.role,
    this.email,
    this.fullName,
    this.avatar,
  });

  final String? userId;
  final String? role;
  final String? email;
  final String? fullName;
  final String? avatar;

  bool get isAuthenticated => userId != null && userId!.isNotEmpty;
}

abstract interface class SessionReader {
  SessionSnapshot get current;
  Stream<SessionSnapshot> get changes;
  bool get isAuthenticated;
  String? get userId;
  String? get role;
}

abstract interface class SessionUpdater {
  void syncUser({
    String? email,
    String? fullName,
    String? avatar,
    String? role,
  });

  Future<void> clearSession();
}

abstract interface class SessionLogoutHandler {
  Future<void> logout();
}
