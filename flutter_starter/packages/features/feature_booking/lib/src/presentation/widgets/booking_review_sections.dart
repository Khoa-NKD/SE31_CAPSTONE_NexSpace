import 'package:core/module.dart';
import 'package:feature_booking/src/domain/utils/resource_status_helper.dart';
import 'package:feature_booking/src/presentation/cubit/booking_review_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/booking_review_state.dart';
import 'package:feature_booking/src/presentation/widgets/booking_addons_selector.dart';
import 'package:feature_booking/src/presentation/widgets/booking_price_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class BookingReviewBody extends StatelessWidget {
  const BookingReviewBody({
    super.key,
    required this.state,
    required this.notesController,
    required this.turnstileController,
    required this.onTurnstileToken,
  });

  final BookingReviewState state;
  final TextEditingController notesController;
  final TurnstileController turnstileController;
  final ValueChanged<String?> onTurnstileToken;

  @override
  Widget build(BuildContext context) {
    final env = getIt<AppEnvironmentConfig>();
    final cubit = context.read<BookingReviewCubit>();
    final hold = state.activeHold;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (hold != null && !state.holdExpired)
          _HoldCountdownBanner(
            remainingSeconds: state.remainingSeconds,
            remainingAttempts: hold.remainingHoldAttempts,
            onRelease: () async {
              final released = await cubit.releaseHold();
              if (released && context.mounted) {
                context.pop();
              }
            },
          ),
        if (state.isConflict || (hold?.isBookingSuspended ?? false))
          Card(
            color: Theme.of(context).colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                state.errorMessage ??
                    'Chỗ ngồi đang có người khác giữ hoặc tài khoản tạm khoá giữ chỗ.',
              ),
            ),
          ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hold?.workspaceName ??
                      state.createdBooking?.workspaceName ??
                      'Không gian đã chọn',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  hold?.resourceName ??
                      state.priceCalculation?.resourceName ??
                      'Chỗ ngồi #${state.resourceId}',
                ),
                const SizedBox(height: 4),
                Text('${state.startTime} → ${state.endTime}'),
                const SizedBox(height: 12),
                TextField(
                  controller: notesController,
                  decoration: const InputDecoration(
                    labelText: 'Ghi chú (tuỳ chọn)',
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        BookingAddonsSelector(
          addons: state.availableAddons,
          selectedIds: state.selectedAmenityIds,
          onToggle: cubit.toggleAddon,
        ),
        const SizedBox(height: 12),
        BookingPriceSummaryCard(
          priceCalculation: state.priceCalculation,
          fallbackBooking: state.createdBooking,
        ),
        if (env.hasTurnstile) ...[
          const SizedBox(height: 12),
          TurnstileWidget(
            siteKey: env.turnstileSiteKey,
            baseUrl: env.turnstileBaseUrl,
            action: TurnstileAction.createBooking,
            controller: turnstileController,
            onTokenChanged: onTurnstileToken,
          ),
        ],
      ],
    );
  }
}

class _HoldCountdownBanner extends StatelessWidget {
  const _HoldCountdownBanner({
    required this.remainingSeconds,
    required this.remainingAttempts,
    required this.onRelease,
  });

  final int remainingSeconds;
  final int? remainingAttempts;
  final VoidCallback onRelease;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: ListTile(
        leading: const Icon(Icons.timer_outlined),
        title: Text('Đang giữ chỗ: ${formatCountdownMmSs(remainingSeconds)}'),
        subtitle: remainingAttempts != null
            ? Text('Lượt giữ chỗ còn lại: $remainingAttempts')
            : null,
        trailing: TextButton(
          onPressed: onRelease,
          child: const Text('Nhả chỗ'),
        ),
      ),
    );
  }
}

class ReviewBottomBar extends StatelessWidget {
  const ReviewBottomBar({
    super.key,
    required this.state,
    required this.onConfirm,
  });

  final BookingReviewState state;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final disabled =
        state.isSubmitting || state.isConflict || state.holdExpired;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FilledButton(
          onPressed: disabled ? null : onConfirm,
          child: state.isSubmitting
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Xác nhận & Xem vé / Thanh toán'),
        ),
      ),
    );
  }
}
