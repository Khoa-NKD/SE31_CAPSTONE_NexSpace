import 'package:core/module.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:feature_booking/src/domain/utils/resource_status_helper.dart';
import 'package:feature_booking/src/presentation/cubit/my_refunds_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/my_refunds_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:ui_kit/ui_kit.dart';

class MyRefundsPage extends StatelessWidget {
  const MyRefundsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MyRefundsCubit>()..load(),
      child: const _MyRefundsView(),
    );
  }
}

class _MyRefundsView extends StatelessWidget {
  const _MyRefundsView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyRefundsCubit, MyRefundsState>(
      listenWhen: (prev, curr) =>
          prev.infoMessage != curr.infoMessage ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
          context.read<MyRefundsCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Yêu cầu hoàn tiền')),
          body: _RefundsBody(state: state),
        );
      },
    );
  }
}

class _RefundsBody extends StatelessWidget {
  const _RefundsBody({required this.state});

  final MyRefundsState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyRefundsCubit>();
    if (state.isLoading && state.items.isEmpty) {
      return const LoadingView();
    }
    if (state.errorMessage != null && state.items.isEmpty) {
      return ErrorView(
        message: state.errorMessage!,
        onRetry: () => cubit.load(statusFilter: state.statusFilter),
      );
    }
    if (state.items.isEmpty) {
      return const EmptyView(message: 'Bạn chưa có yêu cầu hoàn tiền nào.');
    }

    final money = NumberFormat('#,##0', 'vi_VN');
    return RefreshIndicator(
      onRefresh: () => cubit.load(statusFilter: state.statusFilter),
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: state.items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = state.items[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '#${item.bookingCode}',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const Spacer(),
                      Chip(label: Text(refundStatusLabel(item.status))),
                    ],
                  ),
                  Text(item.workspaceName ?? '--'),
                  Text(
                    'Số tiền yêu cầu: ${money.format(item.requestedAmount)}đ',
                  ),
                  if (item.needsBankInfo) ...[
                    const SizedBox(height: 8),
                    FilledButton.tonal(
                      onPressed: () =>
                          _promptBankInfo(context, item, state.banks),
                      child: const Text('Cập nhật TK nhận hoàn'),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _promptBankInfo(
    BuildContext context,
    RefundRequestRecord record,
    List<BankOption> banks,
  ) async {
    final res = await showDialog<_BankInfoResult>(
      context: context,
      builder: (_) => _UpdateBankDialog(banks: banks),
    );
    if (res != null && context.mounted) {
      await context.read<MyRefundsCubit>().updateBankInfo(
        refundId: record.id,
        bankName: res.bank.name,
        bankBin: res.bank.bin,
        bankAccountNumber: res.accountNumber,
        bankAccountName: res.accountName,
      );
    }
  }
}

class _BankInfoResult {
  const _BankInfoResult({
    required this.bank,
    required this.accountNumber,
    required this.accountName,
  });

  final BankOption bank;
  final String accountNumber;
  final String accountName;
}

class _UpdateBankDialog extends StatefulWidget {
  const _UpdateBankDialog({required this.banks});

  final List<BankOption> banks;

  @override
  State<_UpdateBankDialog> createState() => _UpdateBankDialogState();
}

class _UpdateBankDialogState extends State<_UpdateBankDialog> {
  final _accNumController = TextEditingController();
  final _accNameController = TextEditingController();
  BankOption? _selected;

  @override
  void dispose() {
    _accNumController.dispose();
    _accNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Thông tin ngân hàng nhận hoàn'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<BankOption>(
            initialValue: _selected,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Ngân hàng'),
            items: widget.banks
                .map(
                  (b) => DropdownMenuItem(
                    value: b,
                    child: Text(b.shortName ?? b.name),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _selected = v),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _accNumController,
            decoration: const InputDecoration(labelText: 'Số tài khoản'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _accNameController,
            decoration: const InputDecoration(labelText: 'Tên chủ tài khoản'),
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
            if (_selected == null ||
                _accNumController.text.trim().isEmpty ||
                _accNameController.text.trim().isEmpty) {
              return;
            }
            Navigator.of(context).pop(
              _BankInfoResult(
                bank: _selected!,
                accountNumber: _accNumController.text.trim(),
                accountName: _accNameController.text.trim(),
              ),
            );
          },
          child: const Text('Lưu'),
        ),
      ],
    );
  }
}
