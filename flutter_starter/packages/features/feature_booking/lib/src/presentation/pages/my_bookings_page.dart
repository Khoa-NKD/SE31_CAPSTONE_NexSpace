import 'package:core/module.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/utils/resource_status_helper.dart';
import 'package:feature_booking/src/presentation/cubit/my_bookings_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/my_bookings_state.dart';
import 'package:feature_booking/src/presentation/widgets/cancel_booking_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:ui_kit/ui_kit.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MyBookingsCubit>()..load(),
      child: const _MyBookingsView(),
    );
  }
}

class _MyBookingsView extends StatelessWidget {
  const _MyBookingsView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyBookingsCubit, MyBookingsState>(
      listenWhen: (prev, curr) =>
          prev.infoMessage != curr.infoMessage ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
          context.read<MyBookingsCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Đơn đặt chỗ của tôi'),
            actions: [
              TextButton(
                onPressed: () => context.push(AppRoutes.paymentHistory),
                child: const Text('Giao dịch'),
              ),
              TextButton(
                onPressed: () => context.push(AppRoutes.myRefunds),
                child: const Text('Hoàn tiền'),
              ),
            ],
          ),
          body: Column(
            children: [
              _StatusFilterStrip(selected: state.statusFilter),
              Expanded(child: _BookingsListBody(state: state)),
            ],
          ),
        );
      },
    );
  }
}

class _StatusFilterStrip extends StatelessWidget {
  const _StatusFilterStrip({required this.selected});

  final BookingStatus? selected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyBookingsCubit>();
    final filters = <BookingStatus?>[
      null,
      BookingStatus.pendingPayment,
      BookingStatus.pendingApproval,
      BookingStatus.confirmed,
      BookingStatus.checkedIn,
      BookingStatus.completed,
      BookingStatus.cancelled,
      BookingStatus.expired,
    ];
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final status = filters[index];
          return ChoiceChip(
            label: Text(status == null ? 'Tất cả' : bookingStatusLabel(status)),
            selected: selected == status,
            onSelected: (_) => cubit.load(statusFilter: status),
          );
        },
      ),
    );
  }
}

class _BookingsListBody extends StatelessWidget {
  const _BookingsListBody({required this.state});

  final MyBookingsState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyBookingsCubit>();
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
      return EmptyView(
        message: 'Chưa có đơn đặt chỗ nào.',
        actionLabel: 'Tìm không gian',
        onAction: () => context.push(AppRoutes.workspaces),
      );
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
          return _BookingItemCard(
            booking: state.items[index],
            onCancel: () => _cancelBooking(context, state.items[index].id),
          );
        },
      ),
    );
  }

  Future<void> _cancelBooking(BuildContext context, int bookingId) async {
    final cubit = context.read<MyBookingsCubit>();
    final preview = await cubit.fetchCancellationPreview(bookingId);
    if (preview == null || !context.mounted) return;
    final res = await showDialog<CancelBookingDialogResult>(
      context: context,
      builder: (_) =>
          CancelBookingDialog(preview: preview, banks: cubit.state.banks),
    );
    if (res != null && context.mounted) {
      await cubit.cancelBooking(
        bookingId: bookingId,
        reason: res.reason,
        bankName: res.bankName,
        bankBin: res.bankBin,
        bankAccountNumber: res.bankAccountNumber,
        bankAccountName: res.bankAccountName,
      );
    }
  }
}

class _BookingItemCard extends StatelessWidget {
  const _BookingItemCard({required this.booking, required this.onCancel});

  final BookingRecord booking;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat('#,##0', 'vi_VN');
    final canCancel =
        booking.status == BookingStatus.pendingPayment ||
        booking.status == BookingStatus.pendingApproval ||
        booking.status == BookingStatus.confirmed;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '#${booking.bookingCode}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const Spacer(),
                Chip(label: Text(bookingStatusLabel(booking.status))),
              ],
            ),
            const SizedBox(height: 6),
            Text(booking.workspaceName ?? 'Không gian làm việc'),
            Text(
              '${booking.resourceName ?? ''} • ${money.format(booking.finalPrice)}đ',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (booking.startTime != null)
              Text(
                '${booking.startTime} → ${booking.endTime ?? ''}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                if (booking.status == BookingStatus.pendingPayment)
                  FilledButton(
                    onPressed: () => context.push(
                      AppRoutes.paymentCheckoutOf(
                        booking.id,
                        bookingCode: booking.bookingCode,
                        seatCode: booking.resourceCode,
                        serverTime: booking.serverTime,
                        holdExpiresAt: booking.holdExpiresAt,
                      ),
                    ),
                    child: const Text('Thanh toán'),
                  ),
                FilledButton.tonal(
                  onPressed: () => context.push(
                    AppRoutes.bookingConfirmationOf(
                      bookingId: booking.id,
                      bookingCode: booking.bookingCode,
                    ),
                  ),
                  child: const Text('Xem QR & Chi tiết'),
                ),
                if (booking.status == BookingStatus.confirmed ||
                    booking.status == BookingStatus.checkedIn ||
                    booking.status == BookingStatus.completed)
                  OutlinedButton(
                    onPressed: () => context.push(
                      AppRoutes.paymentReceiptOf(
                        booking.id,
                        bookingCode: booking.bookingCode,
                      ),
                    ),
                    child: const Text('Hoá đơn'),
                  ),
                IconButton(
                  tooltip: 'Nhắn tin hỗ trợ',
                  onPressed: () => context.push(
                    AppRoutes.chatThreadOf(bookingId: booking.id),
                  ),
                  icon: const Icon(Icons.chat_bubble_outline, size: 20),
                ),
                if (canCancel)
                  TextButton(onPressed: onCancel, child: const Text('Huỷ đơn')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
