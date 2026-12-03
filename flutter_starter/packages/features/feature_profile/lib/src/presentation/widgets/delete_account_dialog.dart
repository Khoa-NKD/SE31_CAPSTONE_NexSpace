import 'package:flutter/material.dart';

class DeleteAccountResult {
  const DeleteAccountResult({required this.password, this.reason});

  final String password;
  final String? reason;
}

class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({super.key});

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  final _passwordController = TextEditingController();
  final _reasonController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Xoá tài khoản vĩnh viễn'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Hành động này sẽ vô hiệu hoá tài khoản và kết thúc phiên đăng nhập của bạn.',
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _passwordController,
            obscureText: _obscure,
            decoration: InputDecoration(
              labelText: 'Mật khẩu xác nhận',
              suffixIcon: IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _reasonController,
            decoration: const InputDecoration(labelText: 'Lý do (tuỳ chọn)'),
            maxLines: 2,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Huỷ'),
        ),
        FilledButton(
          onPressed: () {
            final password = _passwordController.text;
            if (password.isEmpty) return;
            Navigator.of(context).pop(
              DeleteAccountResult(
                password: password,
                reason: _reasonController.text.trim(),
              ),
            );
          },
          child: const Text('Xác nhận xoá'),
        ),
      ],
    );
  }
}
