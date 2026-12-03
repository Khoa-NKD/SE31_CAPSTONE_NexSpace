import 'package:core/module.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/presentation/cubit/booking_confirmation_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/booking_confirmation_state.dart';
import 'package:feature_booking/src/presentation/widgets/cancel_booking_dialog.dart';
import 'package:feature_booking/src/presentation/widgets/digital_pass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class BookingConfirmationPage extends StatelessWidget {
  const BookingConfirmationPage({super.key, this.bookingId, this.bookingCode});

  final int? bookingId;
  final String? bookingCode;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<BookingConfirmationCubit>()
            ..load(bookingId: bookingId, bookingCode: bookingCode),
      child: _ConfirmationView(bookingId: bookingId, bookingCode: bookingCode),
    );
  }
}

class _ConfirmationView extends StatelessWidget {
  const _ConfirmationView({this.bookingId, this.bookingCode});

  final int? bookingId;
  final String? bookingCode;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingConfirmationCubit, BookingConfirmationState>(
      listenWhen: (prev, curr) =>
          prev.infoMessage != curr.infoMessage ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Chi tiết đặt chỗ & Mã QR')),
          body: _ConfirmationBody(
            bookingId: bookingId,
            bookingCode: bookingCode,
            state: state,
          ),
        );
      },
    );
  }
}

class _ConfirmationBody extends StatelessWidget {
  const _ConfirmationBody({
    this.bookingId,
    this.bookingCode,
    required this.state,
  });

  final int? bookingId;
  final String? bookingCode;
  final BookingConfirmationState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BookingConfirmationCubit>();
    if (state.isLoading && state.booking == null) {
      return const LoadingView();
    }
    final booking = state.booking;
    if (booking == null) {
      return ErrorView(
        message: state.errorMessage ?? 'Không tìm thấy đơn đặt chỗ',
        onRetry: () =>
            cubit.load(bookingId: bookingId, bookingCode: bookingCode),
      );
    }

    final canPay = booking.status == BookingStatus.pendingPayment;
    final canViewReceipt =
        booking.status == BookingStatus.confirmed ||
        booking.status == BookingStatus.checkedIn ||
        booking.status == BookingStatus.completed;
    final canCancel =
        booking.status == BookingStatus.pendingPayment ||
        booking.status == BookingStatus.pendingApproval ||
        booking.status == BookingStatus.confirmed;

    return RefreshIndicator(
      onRefresh: () => cubit.load(bookingId: booking.id),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DigitalPassCard(booking: booking),
          const SizedBox(height: 16),
          if (canPay)
            FilledButton.icon(
              onPressed: () async {
                await context.push(
                  AppRoutes.paymentCheckoutOf(
                    booking.id,
                    bookingCode: booking.bookingCode,
                    seatCode: booking.resourceCode,
                    serverTime: booking.serverTime,
                    holdExpiresAt: booking.holdExpiresAt,
                  ),
                );
                if (context.mounted) {
                  await cubit.load(bookingId: booking.id);
                }
              },
              icon: const Icon(Icons.qr_code_2),
              label: const Text('Thanh toán VietQR qua PayOS'),
            ),
          if (canPay) const SizedBox(height: 10),
          if (canViewReceipt) ...[
            FilledButton.tonalIcon(
              onPressed: () => context.push(
                AppRoutes.paymentReceiptOf(
                  booking.id,
                  bookingCode: booking.bookingCode,
                ),
              ),
              icon: const Icon(Icons.receipt_long_outlined),
              label: const Text('Hoá đơn điện tử (PDF)'),
            ),
            const SizedBox(height: 10),
          ],
          OutlinedButton.icon(
            onPressed: () =>
                context.push(AppRoutes.chatThreadOf(bookingId: booking.id)),
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Nhắn tin với Chủ không gian'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => context.go(AppRoutes.myBookings),
            icon: const Icon(Icons.list_alt_outlined),
            label: const Text('Đơn đặt chỗ của tôi'),
          ),
          if (canCancel) ...[
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: state.isCancelling
                  ? null
                  : () => _handleCancel(context, state),
              icon: const Icon(Icons.cancel_outlined),
              label: const Text('Huỷ đơn đặt chỗ'),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _handleCancel(
    BuildContext context,
    BookingConfirmationState state,
  ) async {
    final cubit = context.read<BookingConfirmationCubit>();
    final preview = await cubit.loadCancellationPreview();
    if (preview == null || !context.mounted) return;
    final result = await showDialog<CancelBookingDialogResult>(
      context: context,
      builder: (_) =>
          CancelBookingDialog(preview: preview, banks: cubit.state.banks),
    );
    if (result != null && context.mounted) {
      await cubit.cancelBooking(
        reason: result.reason,
        bankName: result.bankName,
        bankBin: result.bankBin,
        bankAccountNumber: result.bankAccountNumber,
        bankAccountName: result.bankAccountName,
      );
    }
  }
}
