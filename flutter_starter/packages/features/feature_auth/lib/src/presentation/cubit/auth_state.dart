import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated }

@freezed
abstract class AuthState with _$AuthState {
  const AuthState._();

  const factory AuthState({
    @Default(AuthStatus.initial) AuthStatus status,
    AuthUser? user,
    String? message,
  }) = _AuthState;

  bool get isAuthenticated =>
      status == AuthStatus.authenticated && user != null;

  bool get isLoading =>
      status == AuthStatus.initial || status == AuthStatus.loading;
}
