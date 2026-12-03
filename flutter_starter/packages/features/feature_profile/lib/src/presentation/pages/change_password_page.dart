import 'package:core/module.dart';
import 'package:feature_profile/src/domain/validators/profile_validators.dart';
import 'package:feature_profile/src/presentation/cubit/change_password_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/change_password_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChangePasswordCubit>(),
      child: const _ChangePasswordForm(),
    );
  }
}

class _ChangePasswordForm extends StatefulWidget {
  const _ChangePasswordForm();

  @override
  State<_ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<_ChangePasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _oldController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscureOld = true;
  bool _obscureNew = true;

  @override
  void dispose() {
    _oldController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
      listenWhen: (prev, curr) =>
          prev.errorMessage != curr.errorMessage ||
          (!prev.isSuccess && curr.isSuccess),
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        } else if (state.isSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Đổi mật khẩu thành công')),
          );
          context.pop();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Đổi mật khẩu')),
          body: _ChangePasswordFields(
            formKey: _formKey,
            oldController: _oldController,
            newController: _newController,
            confirmController: _confirmController,
            obscureOld: _obscureOld,
            obscureNew: _obscureNew,
            isSubmitting: state.isSubmitting,
            onToggleOld: () => setState(() => _obscureOld = !_obscureOld),
            onToggleNew: () => setState(() => _obscureNew = !_obscureNew),
            onSubmit: _submit,
          ),
        );
      },
    );
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<ChangePasswordCubit>().submit(
      oldPassword: _oldController.text,
      newPassword: _newController.text,
      confirmNewPassword: _confirmController.text,
    );
  }
}

class _ChangePasswordFields extends StatelessWidget {
  const _ChangePasswordFields({
    required this.formKey,
    required this.oldController,
    required this.newController,
    required this.confirmController,
    required this.obscureOld,
    required this.obscureNew,
    required this.isSubmitting,
    required this.onToggleOld,
    required this.onToggleNew,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController oldController;
  final TextEditingController newController;
  final TextEditingController confirmController;
  final bool obscureOld;
  final bool obscureNew;
  final bool isSubmitting;
  final VoidCallback onToggleOld;
  final VoidCallback onToggleNew;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: oldController,
              obscureText: obscureOld,
              decoration: InputDecoration(
                labelText: 'Mật khẩu hiện tại',
                suffixIcon: IconButton(
                  onPressed: onToggleOld,
                  icon: Icon(
                    obscureOld
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              validator: (v) => ProfileValidators.validatePassword(
                v ?? '',
                label: 'Mật khẩu hiện tại',
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: newController,
              obscureText: obscureNew,
              decoration: InputDecoration(
                labelText: 'Mật khẩu mới',
                suffixIcon: IconButton(
                  onPressed: onToggleNew,
                  icon: Icon(
                    obscureNew
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              validator: (v) => ProfileValidators.validatePassword(
                v ?? '',
                label: 'Mật khẩu mới',
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: confirmController,
              obscureText: obscureNew,
              decoration: const InputDecoration(
                labelText: 'Xác nhận mật khẩu mới',
              ),
              validator: (v) => ProfileValidators.validateConfirmPassword(
                newController.text,
                v ?? '',
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: isSubmitting ? null : onSubmit,
              child: isSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Cập nhật mật khẩu'),
            ),
          ],
        ),
      ),
    );
  }
}
