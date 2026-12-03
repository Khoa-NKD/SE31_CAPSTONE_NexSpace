// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentCheckoutModel _$PaymentCheckoutModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PaymentCheckoutModel', json, ($checkedConvert) {
  final val = PaymentCheckoutModel(
    orderCode: $checkedConvert('orderCode', (v) => (v as num).toInt()),
    bookingId: $checkedConvert('bookingId', (v) => (v as num).toInt()),
    bookingCode: $checkedConvert('bookingCode', (v) => v as String?),
    amount: $checkedConvert('amount', (v) => (v as num?)?.toDouble() ?? 0),
    currency: $checkedConvert('currency', (v) => v as String? ?? 'VND'),
    qrCode: $checkedConvert('qrCode', (v) => v as String? ?? ''),
    bankBin: $checkedConvert('bankBin', (v) => v as String?),
    bankName: $checkedConvert('bankName', (v) => v as String?),
    accountNumber: $checkedConvert('accountNumber', (v) => v as String?),
    accountName: $checkedConvert('accountName', (v) => v as String?),
    description: $checkedConvert('description', (v) => v as String?),
    expiresAt: $checkedConvert('expiresAt', (v) => v as String?),
    checkoutUrl: $checkedConvert('checkoutUrl', (v) => v as String?),
  );
  return val;
});

PaymentStatusResponseModel _$PaymentStatusResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PaymentStatusResponseModel', json, ($checkedConvert) {
  final val = PaymentStatusResponseModel(
    orderCode: $checkedConvert('orderCode', (v) => (v as num?)?.toInt()),
    bookingId: $checkedConvert('bookingId', (v) => (v as num).toInt()),
    paymentStatus: $checkedConvert(
      'paymentStatus',
      (v) => $enumDecodeNullable(
        _$ApiPaymentStatusEnumMap,
        v,
        unknownValue: ApiPaymentStatus.unknown,
      ),
    ),
    bookingStatus: $checkedConvert(
      'bookingStatus',
      (v) => v as String? ?? 'PENDING_PAYMENT',
    ),
    paidAt: $checkedConvert('paidAt', (v) => v as String?),
    qrTokenHash: $checkedConvert('qrTokenHash', (v) => v as String?),
    pinCode: $checkedConvert('pinCode', (v) => v as String?),
  );
  return val;
});

const _$ApiPaymentStatusEnumMap = {
  ApiPaymentStatus.pending: 'PENDING',
  ApiPaymentStatus.success: 'SUCCESS',
  ApiPaymentStatus.failed: 'FAILED',
  ApiPaymentStatus.cancelled: 'CANCELLED',
  ApiPaymentStatus.expired: 'EXPIRED',
  ApiPaymentStatus.unknown: 'unknown',
};

ExchangeRateResponseModel _$ExchangeRateResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ExchangeRateResponseModel', json, ($checkedConvert) {
  final val = ExchangeRateResponseModel(
    baseCurrency: $checkedConvert('baseCurrency', (v) => v as String? ?? 'USD'),
    targetCurrency: $checkedConvert(
      'targetCurrency',
      (v) => v as String? ?? 'VND',
    ),
    exchangeRate: $checkedConvert(
      'exchangeRate',
      (v) => (v as num?)?.toDouble() ?? 25450,
    ),
    updatedAt: $checkedConvert('updatedAt', (v) => v as String?),
  );
  return val;
});

PaymentTransactionModel _$PaymentTransactionModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PaymentTransactionModel', json, ($checkedConvert) {
  final val = PaymentTransactionModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    orderCode: $checkedConvert('orderCode', (v) => (v as num).toInt()),
    bookingId: $checkedConvert('bookingId', (v) => (v as num?)?.toInt()),
    bookingCode: $checkedConvert('bookingCode', (v) => v as String?),
    workspaceId: $checkedConvert('workspaceId', (v) => (v as num?)?.toInt()),
    workspaceName: $checkedConvert('workspaceName', (v) => v as String?),
    amount: $checkedConvert('amount', (v) => (v as num?)?.toDouble() ?? 0),
    receivedAmount: $checkedConvert(
      'receivedAmount',
      (v) => (v as num?)?.toDouble(),
    ),
    currency: $checkedConvert('currency', (v) => v as String? ?? 'VND'),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$ApiPaymentStatusEnumMap,
        v,
        unknownValue: ApiPaymentStatus.unknown,
      ),
    ),
    reconciliationStatus: $checkedConvert(
      'reconciliationStatus',
      (v) => $enumDecodeNullable(
        _$ApiReconciliationStatusEnumMap,
        v,
        unknownValue: ApiReconciliationStatus.unknown,
      ),
    ),
    reconciliationNote: $checkedConvert(
      'reconciliationNote',
      (v) => v as String?,
    ),
    gatewayTransactionId: $checkedConvert(
      'gatewayTransactionId',
      (v) => v as String?,
    ),
    failureReason: $checkedConvert('failureReason', (v) => v as String?),
    invoiceUrl: $checkedConvert('invoiceUrl', (v) => v as String?),
    paidAt: $checkedConvert('paidAt', (v) => v as String?),
    expiresAt: $checkedConvert('expiresAt', (v) => v as String?),
    createdAt: $checkedConvert('createdAt', (v) => v as String?),
  );
  return val;
});

const _$ApiReconciliationStatusEnumMap = {
  ApiReconciliationStatus.unreconciled: 'UNRECONCILED',
  ApiReconciliationStatus.matched: 'MATCHED',
  ApiReconciliationStatus.mismatch: 'MISMATCH',
  ApiReconciliationStatus.resolved: 'RESOLVED',
  ApiReconciliationStatus.reconciled: 'RECONCILED',
  ApiReconciliationStatus.unknown: 'unknown',
};

InvoiceResponseModel _$InvoiceResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('InvoiceResponseModel', json, ($checkedConvert) {
  final val = InvoiceResponseModel(
    bookingId: $checkedConvert('bookingId', (v) => (v as num).toInt()),
    bookingCode: $checkedConvert('bookingCode', (v) => v as String?),
    orderCode: $checkedConvert('orderCode', (v) => (v as num?)?.toInt()),
    invoiceNumber: $checkedConvert('invoiceNumber', (v) => v as String?),
    invoiceUrl: $checkedConvert('invoiceUrl', (v) => v as String?),
    totalAmount: $checkedConvert(
      'totalAmount',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    currency: $checkedConvert('currency', (v) => v as String? ?? 'VND'),
    status: $checkedConvert('status', (v) => v as String?),
    issuedAt: $checkedConvert('issuedAt', (v) => v as String?),
  );
  return val;
});
