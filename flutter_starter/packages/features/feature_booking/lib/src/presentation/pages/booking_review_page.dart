import 'package:core/module.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/presentation/cubit/booking_review_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/booking_review_state.dart';
import 'package:feature_booking/src/presentation/widgets/booking_review_sections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class BookingReviewPage extends StatelessWidget {
  const BookingReviewPage({
    super.key,
    this.workspaceId,
    this.resourceId,
    this.bookingId,
    this.bookingCode,
    this.startTime,
    this.endTime,
    this.priceType = PriceType.hourly,
    this.partySize = 1,
  });

  final int? workspaceId;
  final int? resourceId;
  final int? bookingId;
  final String? bookingCode;
  final String? startTime;
  final String? endTime;
  final PriceType priceType;
  final int partySize;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<BookingReviewCubit>()
        ..initialize(
          workspaceId: workspaceId,
          resourceId: resourceId,
          bookingId: bookingId,
          bookingCode: bookingCode,
          startTime: startTime,
          endTime: endTime,
          priceType: priceType,
          partySize: partySize,
        ),
      child: const _BookingReviewView(),
    );
  }
}

class _BookingReviewView extends StatefulWidget {
  const _BookingReviewView();

  @override
  State<_BookingReviewView> createState() => _BookingReviewViewState();
}

class _BookingReviewViewState extends State<_BookingReviewView> {
  final _notesController = TextEditingController();
  final _turnstileController = TurnstileController();
  String? _turnstileToken;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingReviewCubit, BookingReviewState>(
      listenWhen: (prev, curr) =>
          prev.infoMessage != curr.infoMessage ||
          prev.errorMessage != curr.errorMessage ||
          (!prev.holdExpired && curr.holdExpired),
      listener: (context, state) {
        if (state.holdExpired) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Phiên giữ chỗ đã hết hạn.')),
          );
          return;
        }
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
          context.read<BookingReviewCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Xác nhận đặt chỗ')),
          body: state.isLoading
              ? const LoadingView()
              : BookingReviewBody(
                  state: state,
                  notesController: _notesController,
                  turnstileController: _turnstileController,
                  onTurnstileToken: (t) => _turnstileToken = t,
                ),
          bottomNavigationBar: state.isLoading
              ? null
              : ReviewBottomBar(
                  state: state,
                  onConfirm: () => _handleConfirm(context),
                ),
        );
      },
    );
  }

  Future<void> _handleConfirm(BuildContext context) async {
    final cubit = context.read<BookingReviewCubit>();
    cubit.setNotes(_notesController.text);
    final booking = await cubit.confirmBooking(turnstileToken: _turnstileToken);
    _turnstileController.reset();
    if (booking != null && context.mounted) {
      if (booking.status == BookingStatus.pendingPayment) {
        context.go(
          AppRoutes.paymentCheckoutOf(
            booking.id,
            bookingCode: booking.bookingCode,
            seatCode: booking.resourceCode,
            serverTime: booking.serverTime,
            holdExpiresAt: booking.holdExpiresAt,
          ),
        );
      } else {
        context.go(
          AppRoutes.bookingConfirmationOf(
            bookingId: booking.id,
            bookingCode: booking.bookingCode,
          ),
        );
      }
    }
  }
}
