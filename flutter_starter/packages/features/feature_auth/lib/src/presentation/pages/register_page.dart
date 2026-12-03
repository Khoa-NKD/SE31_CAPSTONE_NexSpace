import 'package:core/module.dart';
import 'package:feature_auth/src/presentation/cubit/register_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RegisterCubit>(),
      child: const RegisterView(),
    );
  }
}

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tạo tài khoản NexSpace')),
      body: BlocListener<RegisterCubit, RegisterState>(
        listenWhen: (prev, curr) =>
            prev.status != curr.status ||
            prev.errorMessage != curr.errorMessage,
        listener: (context, state) {
          if (state.status == RegisterStatus.success) {
            final email = state.createdUser?.email ?? state.email;
            final verified = state.createdUser?.verified ?? false;
            if (verified) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text('Đăng ký thành công. Hãy đăng nhập.'),
                  ),
                );
              context.go(AppRoutes.login);
              return;
            }
            context.go(AppRoutes.verifyEmailOf(email));
            return;
          }
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          }
        },
        child: const _RegisterFormBody(),
      ),
    );
  }
}

class _RegisterFormBody extends StatefulWidget {
  const _RegisterFormBody();

  @override
  State<_RegisterFormBody> createState() => _RegisterFormBodyState();
}

class _RegisterFormBodyState extends State<_RegisterFormBody> {
  final _turnstileController = TurnstileController();
  String? _turnstileToken;
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final env = getIt<AppEnvironmentConfig>();
    final cubit = context.read<RegisterCubit>();
    final state = context.watch<RegisterCubit>().state;
    final busy = state.isSubmitting;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Field(
                label: 'Tên đăng nhập *',
                error: state.fieldErrors['userName'],
                enabled: !busy,
                onChanged: cubit.userNameChanged,
              ),
              const SizedBox(height: 12),
              _Field(
                label: 'Email *',
                error: state.fieldErrors['email'],
                enabled: !busy,
                keyboardType: TextInputType.emailAddress,
                onChanged: cubit.emailChanged,
              ),
              const SizedBox(height: 12),
              _Field(
                label: 'Họ và tên đệm *',
                error: state.fieldErrors['firstName'],
                enabled: !busy,
                onChanged: cubit.firstNameChanged,
              ),
              const SizedBox(height: 12),
              _Field(
                label: 'Tên',
                enabled: !busy,
                onChanged: cubit.lastNameChanged,
              ),
              const SizedBox(height: 12),
              _Field(
                label: 'Số điện thoại',
                error: state.fieldErrors['phone'],
                enabled: !busy,
                keyboardType: TextInputType.phone,
                onChanged: cubit.phoneChanged,
              ),
              const SizedBox(height: 12),
              TextField(
                enabled: !busy,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: 'Mật khẩu *',
                  errorText: state.fieldErrors['password'],
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  ),
                ),
                onChanged: cubit.passwordChanged,
              ),
              const SizedBox(height: 16),
              if (env.hasTurnstile) ...[
                TurnstileWidget(
                  siteKey: env.turnstileSiteKey,
                  baseUrl: env.turnstileBaseUrl,
                  action: TurnstileAction.register,
                  controller: _turnstileController,
                  onTokenChanged: (t) => _turnstileToken = t,
                ),
                const SizedBox(height: 12),
              ],
              FilledButton(
                onPressed: busy
                    ? null
                    : () async {
                        await cubit.submitted(turnstileToken: _turnstileToken);
                        _turnstileController.reset();
                      },
                child: Text(busy ? 'Đang tạo tài khoản...' : 'Đăng ký'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.onChanged,
    this.error,
    this.enabled = true,
    this.keyboardType,
  });

  final String label;
  final String? error;
  final bool enabled;
  final TextInputType? keyboardType;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      enabled: enabled,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        errorText: error,
        border: const OutlineInputBorder(),
      ),
      onChanged: onChanged,
    );
  }
}
