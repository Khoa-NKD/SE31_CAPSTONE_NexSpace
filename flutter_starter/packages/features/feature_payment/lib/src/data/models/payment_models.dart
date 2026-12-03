import 'package:feature_payment/src/data/models/payment_enums.dart';
import 'package:feature_payment/src/domain/entities/payment.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payment_models.g.dart';

@JsonSerializable(createToJson: false)
class PaymentCheckoutModel {
  const PaymentCheckoutModel({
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

  factory PaymentCheckoutModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentCheckoutModelFromJson(json);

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

  PaymentCheckout toEntity() => PaymentCheckout(
    orderCode: orderCode,
    bookingId: bookingId,
    bookingCode: bookingCode,
    amount: amount,
    currency: currency,
    qrCode: qrCode,
    bankBin: bankBin,
    bankName: bankName,
    accountNumber: accountNumber,
    accountName: accountName,
    description: description,
    expiresAt: expiresAt,
    checkoutUrl: checkoutUrl,
  );
}

@JsonSerializable(createToJson: false)
class PaymentStatusResponseModel {
  const PaymentStatusResponseModel({
    this.orderCode,
    required this.bookingId,
    this.paymentStatus,
    this.bookingStatus = 'PENDING_PAYMENT',
    this.paidAt,
    this.qrTokenHash,
    this.pinCode,
  });

  factory PaymentStatusResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentStatusResponseModelFromJson(json);

  final int? orderCode;
  final int bookingId;
  @JsonKey(unknownEnumValue: ApiPaymentStatus.unknown)
  final ApiPaymentStatus? paymentStatus;
  final String bookingStatus;
  final String? paidAt;
  final String? qrTokenHash;
  final String? pinCode;

  PaymentStatusSnapshot toEntity() => PaymentStatusSnapshot(
    orderCode: orderCode,
    bookingId: bookingId,
    paymentStatus: mapPaymentStatus(paymentStatus),
    bookingStatus: bookingStatus,
    paidAt: paidAt,
    qrTokenHash: qrTokenHash,
    pinCode: pinCode,
  );
}

@JsonSerializable(createToJson: false)
class ExchangeRateResponseModel {
  const ExchangeRateResponseModel({
    this.baseCurrency = 'USD',
    this.targetCurrency = 'VND',
    this.exchangeRate = 25450,
    this.updatedAt,
  });

  factory ExchangeRateResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ExchangeRateResponseModelFromJson(json);

  final String baseCurrency;
  final String targetCurrency;
  final double exchangeRate;
  final String? updatedAt;

  ExchangeRateQuote toEntity() => ExchangeRateQuote(
    baseCurrency: baseCurrency,
    targetCurrency: targetCurrency,
    exchangeRate: exchangeRate,
    updatedAt: updatedAt,
  );
}

@JsonSerializable(createToJson: false)
class PaymentTransactionModel {
  const PaymentTransactionModel({
    required this.id,
    required this.orderCode,
    this.bookingId,
    this.bookingCode,
    this.workspaceId,
    this.workspaceName,
    this.amount = 0,
    this.receivedAmount,
    this.currency = 'VND',
    this.status,
    this.reconciliationStatus,
    this.reconciliationNote,
    this.gatewayTransactionId,
    this.failureReason,
    this.invoiceUrl,
    this.paidAt,
    this.expiresAt,
    this.createdAt,
  });

  factory PaymentTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentTransactionModelFromJson(json);

  final int id;
  final int orderCode;
  final int? bookingId;
  final String? bookingCode;
  final int? workspaceId;
  final String? workspaceName;
  final double amount;
  final double? receivedAmount;
  final String currency;
  @JsonKey(unknownEnumValue: ApiPaymentStatus.unknown)
  final ApiPaymentStatus? status;
  @JsonKey(unknownEnumValue: ApiReconciliationStatus.unknown)
  final ApiReconciliationStatus? reconciliationStatus;
  final String? reconciliationNote;
  final String? gatewayTransactionId;
  final String? failureReason;
  final String? invoiceUrl;
  final String? paidAt;
  final String? expiresAt;
  final String? createdAt;

  PaymentTransaction toEntity() => PaymentTransaction(
    id: id,
    orderCode: orderCode,
    bookingId: bookingId,
    bookingCode: bookingCode,
    workspaceId: workspaceId,
    workspaceName: workspaceName,
    amount: amount,
    receivedAmount: receivedAmount,
    currency: currency,
    status: mapPaymentStatus(status),
    reconciliationStatus: mapReconciliationStatus(reconciliationStatus),
    reconciliationNote: reconciliationNote,
    gatewayTransactionId: gatewayTransactionId,
    failureReason: failureReason,
    invoiceUrl: invoiceUrl,
    paidAt: paidAt,
    expiresAt: expiresAt,
    createdAt: createdAt,
  );
}

@JsonSerializable(createToJson: false)
class InvoiceResponseModel {
  const InvoiceResponseModel({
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

  factory InvoiceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$InvoiceResponseModelFromJson(json);

  final int bookingId;
  final String? bookingCode;
  final int? orderCode;
  final String? invoiceNumber;
  final String? invoiceUrl;
  final double totalAmount;
  final String currency;
  final String? status;
  final String? issuedAt;

  InvoiceDetail toEntity() => InvoiceDetail(
    bookingId: bookingId,
    bookingCode: bookingCode,
    orderCode: orderCode,
    invoiceNumber: invoiceNumber,
    invoiceUrl: invoiceUrl,
    totalAmount: totalAmount,
    currency: currency,
    status: status,
    issuedAt: issuedAt,
  );
}
