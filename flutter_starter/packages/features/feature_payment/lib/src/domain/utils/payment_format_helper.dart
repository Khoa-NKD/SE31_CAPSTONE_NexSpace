import 'package:feature_payment/src/domain/entities/payment.dart';

String paymentStatusLabel(PaymentStatus status) => switch (status) {
  PaymentStatus.pending => 'Chờ thanh toán',
  PaymentStatus.success => 'Thành công',
  PaymentStatus.failed => 'Thất bại',
  PaymentStatus.cancelled => 'Đã huỷ',
  PaymentStatus.expired => 'Hết hạn',
};

String reconciliationStatusLabel(ReconciliationStatus status) =>
    switch (status) {
      ReconciliationStatus.unreconciled => 'Chưa đối soát',
      ReconciliationStatus.matched ||
      ReconciliationStatus.reconciled => 'Đã đối soát',
      ReconciliationStatus.mismatch => 'Sai lệch số tiền',
      ReconciliationStatus.resolved => 'Đã xử lý',
    };

int computePaymentRemainingSeconds({
  String? expiresAt,
  String? serverTime,
  int fallbackSeconds = 600,
}) {
  if (expiresAt == null || expiresAt.isEmpty) return fallbackSeconds;
  final expiry = DateTime.tryParse(expiresAt);
  if (expiry == null) return fallbackSeconds;
  final anchor = (serverTime != null && serverTime.isNotEmpty)
      ? (DateTime.tryParse(serverTime) ?? DateTime.now())
      : DateTime.now();
  final diff = expiry.difference(anchor).inSeconds;
  return diff < 0 ? 0 : diff;
}

String formatPaymentMmSs(int totalSeconds) {
  final safe = totalSeconds < 0 ? 0 : totalSeconds;
  final mins = (safe ~/ 60).toString().padLeft(2, '0');
  final secs = (safe % 60).toString().padLeft(2, '0');
  return '$mins:$secs';
}
