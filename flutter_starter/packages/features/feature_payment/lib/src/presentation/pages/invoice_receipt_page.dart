import 'package:core/module.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:feature_payment/src/presentation/cubit/invoice_receipt_cubit.dart';
import 'package:feature_payment/src/presentation/cubit/invoice_receipt_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:url_launcher/url_launcher.dart';

class InvoiceReceiptPage extends StatelessWidget {
  const InvoiceReceiptPage({
    super.key,
    required this.bookingId,
    this.bookingCode,
  });

  final int bookingId;
  final String? bookingCode;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<InvoiceReceiptCubit>()..load(bookingId),
      child: _InvoiceReceiptView(
        bookingId: bookingId,
        bookingCode: bookingCode,
      ),
    );
  }
}

class _InvoiceReceiptView extends StatelessWidget {
  const _InvoiceReceiptView({required this.bookingId, this.bookingCode});

  final int bookingId;
  final String? bookingCode;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceReceiptCubit, InvoiceReceiptState>(
      listenWhen: (prev, curr) =>
          prev.infoMessage != curr.infoMessage ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
          context.read<InvoiceReceiptCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Hoá đơn điện tử VAT')),
          body: _ReceiptBody(bookingId: bookingId, state: state),
        );
      },
    );
  }
}

class _ReceiptBody extends StatelessWidget {
  const _ReceiptBody({required this.bookingId, required this.state});

  final int bookingId;
  final InvoiceReceiptState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InvoiceReceiptCubit>();
    if (state.isLoading && state.invoice == null) {
      return const LoadingView();
    }
    final invoice = state.invoice;
    if (invoice == null) {
      return ErrorView(
        message: state.errorMessage ?? 'Không tải được hoá đơn điện tử.',
        onRetry: () => cubit.load(bookingId),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InvoiceSummaryCard(invoice: invoice),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: state.isDownloading ? null : cubit.downloadPdf,
          icon: state.isDownloading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.download_outlined),
          label: Text(
            state.isDownloading ? 'Đang tải file PDF...' : 'Tải Hoá Đơn PDF',
          ),
        ),
        if (invoice.invoiceUrl != null && invoice.invoiceUrl!.isNotEmpty) ...[
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () async {
              final uri = Uri.tryParse(invoice.invoiceUrl!);
              if (uri != null) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
            icon: const Icon(Icons.open_in_new),
            label: const Text('Mở bản PDF trực tuyến'),
          ),
        ],
      ],
    );
  }
}

class _InvoiceSummaryCard extends StatelessWidget {
  const _InvoiceSummaryCard({required this.invoice});

  final InvoiceDetail invoice;

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat('#,##0', 'vi_VN');
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _ReceiptRow('Số hoá đơn', invoice.invoiceNumber ?? '--'),
            _ReceiptRow(
              'Mã đơn đặt chỗ',
              invoice.bookingCode ?? '#${invoice.bookingId}',
            ),
            if (invoice.orderCode != null)
              _ReceiptRow('Mã giao dịch PayOS', '#${invoice.orderCode}'),
            _ReceiptRow(
              'Tổng tiền',
              '${money.format(invoice.totalAmount)} ${invoice.currency}',
            ),
            _ReceiptRow('Trạng thái', invoice.status ?? 'ISSUED'),
            _ReceiptRow('Ngày phát hành', invoice.issuedAt ?? '--'),
          ],
        ),
      ),
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  const _ReceiptRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
          Text(value, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
