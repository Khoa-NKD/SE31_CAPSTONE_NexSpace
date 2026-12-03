import 'package:core/module.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/domain/utils/payment_format_helper.dart';
import 'package:feature_payment/src/presentation/cubit/payment_history_cubit.dart';
import 'package:feature_payment/src/presentation/cubit/payment_history_state.dart';
import 'package:feature_payment/src/presentation/widgets/payment_transaction_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_kit/ui_kit.dart';

class PaymentHistoryPage extends StatelessWidget {
  const PaymentHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PaymentHistoryCubit>()..load(),
      child: const _PaymentHistoryView(),
    );
  }
}

class _PaymentHistoryView extends StatelessWidget {
  const _PaymentHistoryView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaymentHistoryCubit, PaymentHistoryState>(
      listenWhen: (prev, curr) =>
          prev.infoMessage != curr.infoMessage ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
          context.read<PaymentHistoryCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Lịch sử thanh toán')),
          body: Column(
            children: [
              _PaymentStatusChips(selected: state.statusFilter),
              Expanded(child: _HistoryListBody(state: state)),
            ],
          ),
        );
      },
    );
  }
}

class _PaymentStatusChips extends StatelessWidget {
  const _PaymentStatusChips({required this.selected});

  final PaymentStatus? selected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PaymentHistoryCubit>();
    const options = <PaymentStatus?>[
      null,
      PaymentStatus.pending,
      PaymentStatus.success,
      PaymentStatus.cancelled,
      PaymentStatus.expired,
      PaymentStatus.failed,
    ];
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: options.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final status = options[index];
          return ChoiceChip(
            label: Text(status == null ? 'Tất cả' : paymentStatusLabel(status)),
            selected: selected == status,
            onSelected: (_) => cubit.load(statusFilter: status),
          );
        },
      ),
    );
  }
}

class _HistoryListBody extends StatelessWidget {
  const _HistoryListBody({required this.state});

  final PaymentHistoryState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PaymentHistoryCubit>();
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
      return const EmptyView(message: 'Chưa có giao dịch thanh toán nào.');
    }

    return RefreshIndicator(
      onRefresh: () => cubit.load(statusFilter: state.statusFilter),
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: state.items.length + (state.hasNext ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index >= state.items.length) {
            return Center(
              child: OutlinedButton(
                onPressed: state.isLoadingMore ? null : cubit.loadMore,
                child: state.isLoadingMore
                    ? const CircularProgressIndicator()
                    : Text(
                        'Tải thêm (${state.items.length}/${state.totalElements})',
                      ),
              ),
            );
          }
          final tx = state.items[index];
          return PaymentTransactionCard(
            tx: tx,
            isDownloading: state.isDownloading,
            onDownloadPdf: () {
              if (tx.bookingId != null) {
                cubit.downloadInvoice(tx.bookingId!);
              }
            },
          );
        },
      ),
    );
  }
}
