import 'package:core/module.dart';
import 'package:feature_payment/src/presentation/cubit/payment_checkout_cubit.dart';
import 'package:feature_payment/src/presentation/cubit/payment_checkout_state.dart';
import 'package:feature_payment/src/presentation/pages/payos_webview_page.dart';
import 'package:feature_payment/src/presentation/widgets/payment_checkout_states.dart';
import 'package:feature_payment/src/presentation/widgets/vietqr_transfer_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class PaymentCheckoutPage extends StatelessWidget {
  const PaymentCheckoutPage({
    super.key,
    required this.bookingId,
    this.bookingCode,
    this.seatCode,
    this.serverTime,
    this.holdExpiresAt,
  });

  final int bookingId;
  final String? bookingCode;
  final String? seatCode;
  final String? serverTime;
  final String? holdExpiresAt;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PaymentCheckoutCubit>()
        ..initialize(
          bookingId: bookingId,
          bookingCode: bookingCode,
          seatCode: seatCode,
          serverTime: serverTime,
          holdExpiresAt: holdExpiresAt,
        ),
      child: _PaymentCheckoutView(
        bookingId: bookingId,
        bookingCode: bookingCode,
        seatCode: seatCode,
        serverTime: serverTime,
        holdExpiresAt: holdExpiresAt,
      ),
    );
  }
}

class _PaymentCheckoutView extends StatelessWidget {
  const _PaymentCheckoutView({
    required this.bookingId,
    this.bookingCode,
    this.seatCode,
    this.serverTime,
    this.holdExpiresAt,
  });

  final int bookingId;
  final String? bookingCode;
  final String? seatCode;
  final String? serverTime;
  final String? holdExpiresAt;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaymentCheckoutCubit, PaymentCheckoutState>(
      listenWhen: (prev, curr) =>
          prev.infoMessage != curr.infoMessage ||
          prev.errorMessage != curr.errorMessage ||
          (!prev.isCancelledByUser && curr.isCancelledByUser),
      listener: (context, state) {
        if (state.isCancelledByUser) {
          context.go(AppRoutes.myBookings);
          return;
        }
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
          context.read<PaymentCheckoutCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Thanh toán PayOS VietQR')),
          body: _CheckoutBody(
            state: state,
            onRetry: () => context.read<PaymentCheckoutCubit>().initialize(
              bookingId: bookingId,
              bookingCode: bookingCode,
              seatCode: seatCode,
              serverTime: serverTime,
              holdExpiresAt: holdExpiresAt,
            ),
          ),
        );
      },
    );
  }
}

class _CheckoutBody extends StatelessWidget {
  const _CheckoutBody({required this.state, required this.onRetry});

  final PaymentCheckoutState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PaymentCheckoutCubit>();
    if (state.isLoading) {
      return const LoadingView();
    }
    if (state.isConfirmed) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          PaymentConfirmedCard(
            bookingId: state.bookingId,
            bookingCode: state.bookingCode,
            isDownloading: state.isDownloadingInvoice,
            onDownloadPdf: cubit.downloadInvoicePdf,
          ),
        ],
      );
    }
    final checkout = state.checkout;
    if (checkout == null) {
      return ErrorView(
        message: state.errorMessage ?? 'Không khởi tạo được phiên thanh toán.',
        onRetry: onRetry,
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        VietQrTransferCard(
          checkout: checkout,
          remainingSeconds: state.remainingSeconds,
          isExpired: state.hasTerminated,
          exchangeRate: state.exchangeRate,
        ),
        const SizedBox(height: 14),
        if (state.hasTerminated)
          PaymentExpiredCard(onRetry: onRetry)
        else ...[
          if (checkout.checkoutUrl != null && checkout.checkoutUrl!.isNotEmpty)
            FilledButton.icon(
              onPressed: () async {
                await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) =>
                        PayosWebViewPage(checkoutUrl: checkout.checkoutUrl!),
                  ),
                );
                if (context.mounted) {
                  await cubit.refreshStatus();
                }
              },
              icon: const Icon(Icons.open_in_browser),
              label: const Text('Mở cổng PayOS WebView'),
            ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: cubit.refreshStatus,
            icon: const Icon(Icons.refresh),
            label: const Text('Kiểm tra trạng thái thanh toán'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: state.isCancelling
                ? null
                : () => _confirmCancel(context, cubit),
            child: const Text('Huỷ phiên thanh toán & nhả chỗ'),
          ),
        ],
      ],
    );
  }

  Future<void> _confirmCancel(
    BuildContext context,
    PaymentCheckoutCubit cubit,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Huỷ thanh toán?'),
        content: const Text(
          'Slot giữ chỗ hiện tại sẽ được giải phóng ngay lập tức.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: const Text('Tiếp tục thanh toán'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            child: const Text('Huỷ giao dịch'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await cubit.cancelCheckout();
    }
  }
}
