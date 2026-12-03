import 'package:core/module.dart';
import 'package:feature_auth/src/presentation/cubit/verify_email_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/verify_email_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class VerifyEmailPage extends StatelessWidget {
  const VerifyEmailPage({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<VerifyEmailCubit>()..start(email),
      child: const VerifyEmailView(),
    );
  }
}

class VerifyEmailView extends StatelessWidget {
  const VerifyEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Xác thực Gmail')),
      body: BlocListener<VerifyEmailCubit, VerifyEmailState>(
        listenWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.infoMessage != curr.infoMessage ||
            prev.errorMessage != curr.errorMessage,
        listener: (context, state) {
          if (state.status == VerifyEmailStatus.verified) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(
                  content: Text(
                    'Xác thực tài khoản thành công! Hãy đăng nhập.',
                  ),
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
        child: const _VerifyEmailBody(),
      ),
    );
  }
}

class _VerifyEmailBody extends StatefulWidget {
  const _VerifyEmailBody();

  @override
  State<_VerifyEmailBody> createState() => _VerifyEmailBodyState();
}

class _VerifyEmailBodyState extends State<_VerifyEmailBody> {
  final _tokenController = TextEditingController();
  final _turnstileController = TurnstileController();
  String? _turnstileToken;

  @override
  void dispose() {
    _tokenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final env = getIt<AppEnvironmentConfig>();
    final cubit = context.read<VerifyEmailCubit>();
    final state = context.watch<VerifyEmailCubit>().state;
    final busy =
        state.status == VerifyEmailStatus.resending ||
        state.status == VerifyEmailStatus.verifyingToken;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.mark_email_unread_outlined, size: 56),
              const SizedBox(height: 16),
              Text(
                'Chúng tôi đã gửi liên kết xác thực tới ${state.email.isEmpty ? "email của bạn" : state.email}. Hệ thống đang tự động kiểm tra...',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _tokenController,
                enabled: !busy,
                decoration: const InputDecoration(
                  labelText: 'Hoặc dán mã token xác thực',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: busy
                    ? null
                    : () => cubit.verifyWithToken(_tokenController.text),
                child: const Text('Xác nhận bằng token'),
              ),
              const SizedBox(height: 16),
              if (env.hasTurnstile) ...[
                TurnstileWidget(
                  siteKey: env.turnstileSiteKey,
                  baseUrl: env.turnstileBaseUrl,
                  action: TurnstileAction.resendOtp,
                  controller: _turnstileController,
                  onTokenChanged: (t) => _turnstileToken = t,
                ),
                const SizedBox(height: 12),
              ],
              OutlinedButton(
                onPressed: busy || state.resendCooldownSeconds > 0
                    ? null
                    : () async {
                        await cubit.resend(turnstileToken: _turnstileToken);
                        _turnstileController.reset();
                      },
                child: Text(
                  state.resendCooldownSeconds > 0
                      ? 'Gửi lại sau ${state.resendCooldownSeconds}s'
                      : 'Gửi lại email xác thực',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
