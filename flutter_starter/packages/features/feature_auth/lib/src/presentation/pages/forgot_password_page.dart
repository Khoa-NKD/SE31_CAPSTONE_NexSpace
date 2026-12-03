import 'package:core/module.dart';
import 'package:feature_auth/src/presentation/cubit/forgot_password_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/forgot_password_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key, this.initialToken});

  final String? initialToken;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ForgotPasswordCubit>()..initWithToken(initialToken),
      child: const ForgotPasswordView(),
    );
  }
}

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quên mật khẩu')),
      body: BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
        listenWhen: (prev, curr) =>
            prev.step != curr.step ||
            prev.errorMessage != curr.errorMessage ||
            prev.infoMessage != curr.infoMessage,
        listener: (context, state) {
          if (state.step == ForgotPasswordStep.completed) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(
                  content: Text('Đặt lại mật khẩu thành công! Hãy đăng nhập.'),
                ),
              );
            context.go(AppRoutes.login);
            return;
          }
          final msg = state.errorMessage ?? state.infoMessage;
          if (msg != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(msg)));
          }
        },
        child: const _ForgotPasswordBody(),
      ),
    );
  }
}

class _ForgotPasswordBody extends StatefulWidget {
  const _ForgotPasswordBody();

  @override
  State<_ForgotPasswordBody> createState() => _ForgotPasswordBodyState();
}

class _ForgotPasswordBodyState extends State<_ForgotPasswordBody> {
  final _turnstileController = TurnstileController();
  String? _turnstileToken;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ForgotPasswordCubit>().state;
    final busy = state.status == ForgotPasswordStatus.loading;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: switch (state.step) {
            ForgotPasswordStep.enterContact => _ContactStep(
              busy: busy,
              turnstileController: _turnstileController,
              onTurnstileToken: (t) => _turnstileToken = t,
              getTurnstileToken: () => _turnstileToken,
            ),
            ForgotPasswordStep.enterToken => _TokenStep(busy: busy),
            ForgotPasswordStep.resetPassword ||
            ForgotPasswordStep.completed => _NewPasswordStep(busy: busy),
          },
        ),
      ),
    );
  }
}

class _ContactStep extends StatelessWidget {
  const _ContactStep({
    required this.busy,
    required this.turnstileController,
    required this.onTurnstileToken,
    required this.getTurnstileToken,
  });

  final bool busy;
  final TurnstileController turnstileController;
  final ValueChanged<String?> onTurnstileToken;
  final String? Function() getTurnstileToken;

  @override
  Widget build(BuildContext context) {
    final env = getIt<AppEnvironmentConfig>();
    final cubit = context.read<ForgotPasswordCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          enabled: !busy,
          decoration: const InputDecoration(
            labelText: 'Email hoặc tên đăng nhập',
            border: OutlineInputBorder(),
          ),
          onChanged: cubit.contactChanged,
        ),
        const SizedBox(height: 16),
        if (env.hasTurnstile) ...[
          TurnstileWidget(
            siteKey: env.turnstileSiteKey,
            baseUrl: env.turnstileBaseUrl,
            action: TurnstileAction.forgotPassword,
            controller: turnstileController,
            onTokenChanged: onTurnstileToken,
          ),
          const SizedBox(height: 12),
        ],
        FilledButton(
          onPressed: busy
              ? null
              : () async {
                  await cubit.initiatePressed(
                    turnstileToken: getTurnstileToken(),
                  );
                  turnstileController.reset();
                },
          child: Text(busy ? 'Đang gửi...' : 'Gửi hướng dẫn đặt lại'),
        ),
      ],
    );
  }
}

class _TokenStep extends StatelessWidget {
  const _TokenStep({required this.busy});

  final bool busy;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ForgotPasswordCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          enabled: !busy,
          decoration: const InputDecoration(
            labelText: 'Mã token từ email',
            border: OutlineInputBorder(),
          ),
          onChanged: cubit.tokenChanged,
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: busy ? null : cubit.verifyTokenPressed,
          child: Text(busy ? 'Đang kiểm tra...' : 'Xác minh token'),
        ),
      ],
    );
  }
}

class _NewPasswordStep extends StatelessWidget {
  const _NewPasswordStep({required this.busy});

  final bool busy;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ForgotPasswordCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          enabled: !busy,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Mật khẩu mới',
            border: OutlineInputBorder(),
          ),
          onChanged: cubit.newPasswordChanged,
        ),
        const SizedBox(height: 12),
        TextField(
          enabled: !busy,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Xác nhận mật khẩu mới',
            border: OutlineInputBorder(),
          ),
          onChanged: cubit.confirmPasswordChanged,
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: busy ? null : cubit.completePressed,
          child: Text(busy ? 'Đang lưu...' : 'Đặt lại mật khẩu'),
        ),
      ],
    );
  }
}
