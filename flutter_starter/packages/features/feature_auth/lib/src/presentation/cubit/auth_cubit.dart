import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(
    this._repository,
    this._sessionReader, {
    Duration heartbeatInterval = const Duration(seconds: 60),
  }) : _heartbeatInterval = heartbeatInterval,
       super(const AuthState()) {
    _sessionSub = _sessionReader.changes.listen(_onSessionChanged);
  }

  final AuthRepository _repository;
  final SessionReader _sessionReader;
  final Duration _heartbeatInterval;
  Timer? _heartbeatTimer;
  StreamSubscription<SessionSnapshot>? _sessionSub;

  Future<void> initialize() async {
    emit(state.copyWith(status: AuthStatus.loading, message: null));
    final result = await _repository.restoreSession();
    if (isClosed) return;

    switch (result) {
      case Ok(:final value) when value != null:
        _startHeartbeat();
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: value.user,
            message: null,
          ),
        );
      case Ok():
        _stopHeartbeat();
        emit(const AuthState(status: AuthStatus.unauthenticated));
      case Err(:final failure):
        _stopHeartbeat();
        emit(
          AuthState(
            status: AuthStatus.unauthenticated,
            message: failure.message,
          ),
        );
    }
  }

  void signedIn(AuthSession session) {
    _startHeartbeat();
    emit(
      state.copyWith(
        status: AuthStatus.authenticated,
        user: session.user,
        message: null,
      ),
    );
  }

  Future<void> logout() async {
    _stopHeartbeat();
    await _repository.logout();
    if (isClosed) return;
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }

  void _onSessionChanged(SessionSnapshot snapshot) {
    if (isClosed) return;
    if (!snapshot.isAuthenticated && state.isAuthenticated) {
      _stopHeartbeat();
      emit(const AuthState(status: AuthStatus.unauthenticated));
      return;
    }
    if (snapshot.isAuthenticated && state.user != null) {
      emit(
        state.copyWith(
          user: state.user!.copyWith(
            email: snapshot.email ?? state.user!.email,
            fullName: snapshot.fullName ?? state.user!.fullName,
            avatar: snapshot.avatar ?? state.user!.avatar,
          ),
        ),
      );
    }
  }

  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(_heartbeatInterval, (_) async {
      final result = await _repository.heartbeat();
      if (isClosed) return;
      if (result case Err(:final failure) when failure is UnauthorizedFailure) {
        _stopHeartbeat();
        emit(
          AuthState(
            status: AuthStatus.unauthenticated,
            message: failure.message,
          ),
        );
      }
    });
  }

  void _stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
  }

  @override
  Future<void> close() async {
    _stopHeartbeat();
    await _sessionSub?.cancel();
    return super.close();
  }
}
