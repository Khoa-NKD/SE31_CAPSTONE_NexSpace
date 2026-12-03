import 'dart:typed_data';

enum PaymentStatus { pending, success, failed, cancelled, expired }

enum ReconciliationStatus {
  unreconciled,
  matched,
  mismatch,
  resolved,
  reconciled,
}

class PaymentCheckout {
  const PaymentCheckout({
    required this.orderCode,
    required this.bookingId,
    this.bookingCode,
    this.amount = 0,
    this.currency = 'VND',
    this.qrCode = '',
    this.bankBin,
    this.bankName,
    this.accountNumber,
    this.accountName,
    this.description,
    this.expiresAt,
    this.checkoutUrl,
  });

  final int orderCode;
  final int bookingId;
  final String? bookingCode;
  final double amount;
  final String currency;
  final String qrCode;
  final String? bankBin;
  final String? bankName;
  final String? accountNumber;
  final String? accountName;
  final String? description;
  final String? expiresAt;
  final String? checkoutUrl;
}

class PaymentStatusSnapshot {
  const PaymentStatusSnapshot({
    this.orderCode,
    required this.bookingId,
    this.paymentStatus = PaymentStatus.pending,
    this.bookingStatus = 'PENDING_PAYMENT',
    this.paidAt,
    this.qrTokenHash,
    this.pinCode,
  });

  final int? orderCode;
  final int bookingId;
  final PaymentStatus paymentStatus;
  final String bookingStatus;
  final String? paidAt;
  final String? qrTokenHash;
  final String? pinCode;

  bool get isConfirmed =>
      paymentStatus == PaymentStatus.success || bookingStatus == 'CONFIRMED';

  bool get isTerminated =>
      paymentStatus == PaymentStatus.cancelled ||
      paymentStatus == PaymentStatus.expired ||
      paymentStatus == PaymentStatus.failed ||
      bookingStatus == 'CANCELLED' ||
      bookingStatus == 'EXPIRED';
}

class ExchangeRateQuote {
  const ExchangeRateQuote({
    this.baseCurrency = 'USD',
    this.targetCurrency = 'VND',
    this.exchangeRate = 25450,
    this.updatedAt,
  });

  final String baseCurrency;
  final String targetCurrency;
  final double exchangeRate;
  final String? updatedAt;
}

class PaymentTransaction {
  const PaymentTransaction({
    required this.id,
    required this.orderCode,
    this.bookingId,
    this.bookingCode,
    this.workspaceId,
    this.workspaceName,
    this.amount = 0,
    this.receivedAmount,
    this.currency = 'VND',
    this.status = PaymentStatus.pending,
    this.reconciliationStatus = ReconciliationStatus.unreconciled,
    this.reconciliationNote,
    this.gatewayTransactionId,
    this.failureReason,
    this.invoiceUrl,
    this.paidAt,
    this.expiresAt,
    this.createdAt,
  });

  final int id;
  final int orderCode;
  final int? bookingId;
  final String? bookingCode;
  final int? workspaceId;
  final String? workspaceName;
  final double amount;
  final double? receivedAmount;
  final String currency;
  final PaymentStatus status;
  final ReconciliationStatus reconciliationStatus;
  final String? reconciliationNote;
  final String? gatewayTransactionId;
  final String? failureReason;
  final String? invoiceUrl;
  final String? paidAt;
  final String? expiresAt;
  final String? createdAt;
}

class InvoiceDetail {
  const InvoiceDetail({
    required this.bookingId,
    this.bookingCode,
    this.orderCode,
    this.invoiceNumber,
    this.invoiceUrl,
    this.totalAmount = 0,
    this.currency = 'VND',
    this.status,
    this.issuedAt,
  });

  final int bookingId;
  final String? bookingCode;
  final int? orderCode;
  final String? invoiceNumber;
  final String? invoiceUrl;
  final double totalAmount;
  final String currency;
  final String? status;
  final String? issuedAt;
}

class SavedInvoiceResult {
  const SavedInvoiceResult({required this.bytes, this.savedFilePath});

  final Uint8List bytes;
  final String? savedFilePath;
}
