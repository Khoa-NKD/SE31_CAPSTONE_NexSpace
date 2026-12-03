import 'dart:async';

import 'package:core/module.dart';
import 'package:feature_auth/feature_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/app/modules.dart';
import 'package:ui_kit/ui_kit.dart';

const String _sessionCheckRoute = '/session-check';

GoRouter createAppRouter(
  AuthCubit authCubit, {
  String initialLocation = AppRoutes.home,
}) {
  final refreshNotifier = _AuthRouterRefresh(authCubit.stream);
  return GoRouter(
    initialLocation: initialLocation,
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final location = state.matchedLocation;
      final authState = authCubit.state;

      if (location == _sessionCheckRoute) {
        if (authState.isLoading) return null;
        final redirectTarget = state.uri.queryParameters['redirect'];
        final safeTarget =
            (redirectTarget != null && redirectTarget.startsWith('/'))
            ? redirectTarget
            : AppRoutes.home;
        return authState.isAuthenticated
            ? safeTarget
            : '${AppRoutes.login}?redirect=${Uri.encodeComponent(safeTarget)}';
      }

      if (authState.isLoading) {
        if (AppRoutes.requiresAuth(location)) {
          final target = Uri.encodeComponent(state.uri.toString());
          return '$_sessionCheckRoute?redirect=$target';
        }
        return null;
      }

      if (AppRoutes.requiresAuth(location) && !authState.isAuthenticated) {
        final target = Uri.encodeComponent(state.uri.toString());
        return '${AppRoutes.login}?redirect=$target';
      }

      final isGuestAuthPage =
          location == AppRoutes.login ||
          location == AppRoutes.register ||
          location == AppRoutes.forgotPassword;
      if (isGuestAuthPage && authState.isAuthenticated) {
        final redirectTarget = state.uri.queryParameters['redirect'];
        if (redirectTarget != null && redirectTarget.startsWith('/')) {
          return redirectTarget;
        }
        return AppRoutes.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: _sessionCheckRoute,
        builder: (context, state) => const Scaffold(body: LoadingView()),
      ),
      for (final module in modules) ...module.routes,
    ],
  );
}

class _AuthRouterRefresh extends ChangeNotifier {
  _AuthRouterRefresh(Stream<AuthState> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
