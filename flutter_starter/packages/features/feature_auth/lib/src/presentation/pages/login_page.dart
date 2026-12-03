import 'package:core/module.dart';
import 'package:feature_auth/src/presentation/cubit/auth_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/login_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key, this.redirectTo});

  final String? redirectTo;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoginCubit>(),
      child: LoginView(redirectTo: redirectTo),
    );
  }
}

class LoginView extends StatelessWidget {
  const LoginView({super.key, this.redirectTo});

  final String? redirectTo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đăng nhập NexSpace')),
      body: BlocListener<LoginCubit, LoginState>(
        listenWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.errorMessage != curr.errorMessage,
        listener: (context, state) {
          if (state.status == LoginStatus.success && state.session != null) {
            context.read<AuthCubit>().signedIn(state.session!);
            context.go(redirectTo ?? AppRoutes.home);
            return;
          }
          if (state.status == LoginStatus.requiresVerification) {
            context.push(
              AppRoutes.verifyEmailOf(state.pendingVerificationEmail ?? ''),
            );
            return;
          }
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          }
        },
        child: const _LoginFormBody(),
      ),
    );
  }
}

class _LoginFormBody extends StatefulWidget {
  const _LoginFormBody();

  @override
  State<_LoginFormBody> createState() => _LoginFormBodyState();
}

class _LoginFormBodyState extends State<_LoginFormBody> {
  final _turnstileController = TurnstileController();
  String? _turnstileToken;
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select(
      (LoginCubit c) => c.state.status == LoginStatus.loading,
    );
    final canSubmit = context.select((LoginCubit c) => c.state.canSubmit);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: _LoginFieldsColumn(
            isLoading: isLoading,
            canSubmit: canSubmit,
            obscurePassword: _obscurePassword,
            turnstileController: _turnstileController,
            onToggleObscure: () =>
                setState(() => _obscurePassword = !_obscurePassword),
            onTokenChanged: (t) => _turnstileToken = t,
            onSubmit: () async {
              await context.read<LoginCubit>().submitted(
                turnstileToken: _turnstileToken,
              );
              _turnstileController.reset();
            },
          ),
        ),
      ),
    );
  }
}

class _LoginFieldsColumn extends StatelessWidget {
  const _LoginFieldsColumn({
    required this.isLoading,
    required this.canSubmit,
    required this.obscurePassword,
    required this.turnstileController,
    required this.onToggleObscure,
    required this.onTokenChanged,
    required this.onSubmit,
  });

  final bool isLoading;
  final bool canSubmit;
  final bool obscurePassword;
  final TurnstileController turnstileController;
  final VoidCallback onToggleObscure;
  final ValueChanged<String?> onTokenChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final env = getIt<AppEnvironmentConfig>();
    final cubit = context.read<LoginCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _LoginHeader(),
        const SizedBox(height: 24),
        TextField(
          enabled: !isLoading,
          decoration: const InputDecoration(
            labelText: 'Email hoặc tên đăng nhập',
            border: OutlineInputBorder(),
          ),
          onChanged: cubit.usernameChanged,
        ),
        const SizedBox(height: 16),
        TextField(
          enabled: !isLoading,
          obscureText: obscurePassword,
          decoration: InputDecoration(
            labelText: 'Mật khẩu',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              onPressed: onToggleObscure,
              icon: Icon(
                obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),
          onChanged: cubit.passwordChanged,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: isLoading
                ? null
                : () => context.push(AppRoutes.forgotPassword),
            child: const Text('Quên mật khẩu?'),
          ),
        ),
        if (env.hasTurnstile) ...[
          TurnstileWidget(
            siteKey: env.turnstileSiteKey,
            baseUrl: env.turnstileBaseUrl,
            action: TurnstileAction.login,
            controller: turnstileController,
            onTokenChanged: onTokenChanged,
          ),
          const SizedBox(height: 12),
        ],
        FilledButton(
          onPressed: canSubmit ? onSubmit : null,
          child: Text(isLoading ? 'Đang đăng nhập...' : 'Đăng nhập'),
        ),
        const SizedBox(height: 12),
        if (env.hasGoogleSignIn)
          OutlinedButton.icon(
            onPressed: isLoading ? null : cubit.googleSignInRequested,
            icon: const Icon(Icons.g_mobiledata_rounded, size: 24),
            label: const Text('Tiếp tục với Google'),
          ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text('Chưa có tài khoản?'),
            TextButton(
              onPressed: isLoading
                  ? null
                  : () => context.push(AppRoutes.register),
              child: const Text('Đăng ký ngay'),
            ),
          ],
        ),
      ],
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Chào mừng trở lại', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 6),
        Text(
          'Đăng nhập để đặt chỗ, quản lý lịch hẹn và thanh toán trên NexSpace.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
