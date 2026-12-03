import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';

class EffectiveResourceStatus {
  const EffectiveResourceStatus({
    required this.status,
    required this.available,
    required this.heldByMe,
  });

  final AvailabilityStatus status;
  final bool available;
  final bool heldByMe;
}

EffectiveResourceStatus resolveEffectiveStatus(
  FloorResourceNode node,
  ResourceAvailability? availability,
) {
  final heldByMe = availability?.isOccupiedByMe ?? false;
  final rawState = availability?.state ?? node.state;
  final baseSelectable = availability?.selectable ?? node.selectable;

  if (rawState == AvailabilityStatus.maintenance) {
    return const EffectiveResourceStatus(
      status: AvailabilityStatus.maintenance,
      available: false,
      heldByMe: false,
    );
  }
  if (rawState == AvailabilityStatus.disabled) {
    return const EffectiveResourceStatus(
      status: AvailabilityStatus.disabled,
      available: false,
      heldByMe: false,
    );
  }
  if (rawState == AvailabilityStatus.booked) {
    return const EffectiveResourceStatus(
      status: AvailabilityStatus.booked,
      available: false,
      heldByMe: false,
    );
  }
  if ((rawState == AvailabilityStatus.locked ||
          rawState == AvailabilityStatus.holding) &&
      !heldByMe) {
    return const EffectiveResourceStatus(
      status: AvailabilityStatus.locked,
      available: false,
      heldByMe: false,
    );
  }
  return EffectiveResourceStatus(
    status: heldByMe
        ? AvailabilityStatus.holding
        : AvailabilityStatus.available,
    available: baseSelectable || heldByMe,
    heldByMe: heldByMe,
  );
}

DateTime computeServerAnchoredExpiry({
  String? holdExpiresAt,
  String? serverTime,
  int? fallbackSeconds,
}) {
  final now = DateTime.now();
  final exp = holdExpiresAt == null ? null : DateTime.tryParse(holdExpiresAt);
  final srv = serverTime == null ? null : DateTime.tryParse(serverTime);
  if (exp != null && srv != null) {
    final diff = exp.difference(srv);
    return now.add(diff.isNegative ? Duration.zero : diff);
  }
  if (fallbackSeconds != null && fallbackSeconds > 0) {
    return now.add(Duration(seconds: fallbackSeconds));
  }
  if (exp != null) return exp;
  return now.add(const Duration(minutes: 10));
}

String formatCountdownMmSs(int seconds) {
  final safe = seconds < 0 ? 0 : seconds;
  final mins = (safe ~/ 60).toString().padLeft(2, '0');
  final secs = (safe % 60).toString().padLeft(2, '0');
  return '$mins:$secs';
}

String bookingStatusLabel(BookingStatus status) => switch (status) {
  BookingStatus.pendingApproval => 'Chờ đối tác duyệt',
  BookingStatus.pendingPayment => 'Chờ thanh toán',
  BookingStatus.confirmed => 'Đã xác nhận',
  BookingStatus.checkedIn => 'Đã check-in',
  BookingStatus.completed => 'Hoàn thành',
  BookingStatus.cancelled => 'Đã huỷ',
  BookingStatus.expired => 'Hết hạn giữ chỗ',
  BookingStatus.noShow => 'Không đến',
};

String refundStatusLabel(RefundStatus status) => switch (status) {
  RefundStatus.pending => 'Đang chờ xử lý',
  RefundStatus.approved => 'Đã duyệt hoàn',
  RefundStatus.rejected => 'Từ chối',
  RefundStatus.processed => 'Đã hoàn tiền',
  RefundStatus.failed => 'Hoàn tiền thất bại',
};
