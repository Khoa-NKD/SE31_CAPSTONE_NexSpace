import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:json_annotation/json_annotation.dart';

enum ApiPaymentStatus {
  @JsonValue('PENDING')
  pending,
  @JsonValue('SUCCESS')
  success,
  @JsonValue('FAILED')
  failed,
  @JsonValue('CANCELLED')
  cancelled,
  @JsonValue('EXPIRED')
  expired,
  unknown,
}

enum ApiReconciliationStatus {
  @JsonValue('UNRECONCILED')
  unreconciled,
  @JsonValue('MATCHED')
  matched,
  @JsonValue('MISMATCH')
  mismatch,
  @JsonValue('RESOLVED')
  resolved,
  @JsonValue('RECONCILED')
  reconciled,
  unknown,
}

PaymentStatus mapPaymentStatus(ApiPaymentStatus? raw) => switch (raw) {
  ApiPaymentStatus.success => PaymentStatus.success,
  ApiPaymentStatus.failed => PaymentStatus.failed,
  ApiPaymentStatus.cancelled => PaymentStatus.cancelled,
  ApiPaymentStatus.expired => PaymentStatus.expired,
  ApiPaymentStatus.pending ||
  ApiPaymentStatus.unknown ||
  null => PaymentStatus.pending,
};

ReconciliationStatus mapReconciliationStatus(ApiReconciliationStatus? raw) =>
    switch (raw) {
      ApiReconciliationStatus.matched => ReconciliationStatus.matched,
      ApiReconciliationStatus.mismatch => ReconciliationStatus.mismatch,
      ApiReconciliationStatus.resolved => ReconciliationStatus.resolved,
      ApiReconciliationStatus.reconciled => ReconciliationStatus.reconciled,
      ApiReconciliationStatus.unreconciled ||
      ApiReconciliationStatus.unknown ||
      null => ReconciliationStatus.unreconciled,
    };

String paymentStatusToQuery(PaymentStatus status) => switch (status) {
  PaymentStatus.pending => 'PENDING',
  PaymentStatus.success => 'SUCCESS',
  PaymentStatus.failed => 'FAILED',
  PaymentStatus.cancelled => 'CANCELLED',
  PaymentStatus.expired => 'EXPIRED',
};
