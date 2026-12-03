import 'package:json_annotation/json_annotation.dart';

part 'booking_request_models.g.dart';

@JsonSerializable(createFactory: false, includeIfNull: false)
class CalculatePriceRequestModel {
  const CalculatePriceRequestModel({
    required this.workspaceId,
    required this.resourceId,
    required this.startTime,
    required this.endTime,
    required this.priceType,
    this.amenityIds = const [],
  });

  final int workspaceId;
  final int resourceId;
  final String startTime;
  final String endTime;
  final String priceType;
  final List<int> amenityIds;

  Map<String, dynamic> toJson() => _$CalculatePriceRequestModelToJson(this);
}

@JsonSerializable(createFactory: false, includeIfNull: false)
class HoldResourceRequestModel {
  const HoldResourceRequestModel({
    required this.resourceId,
    required this.startTime,
    required this.endTime,
    required this.partySize,
    required this.priceType,
    this.amenityIds = const [],
    this.notes,
    this.turnstileToken,
  });

  final int resourceId;
  final String startTime;
  final String endTime;
  final int partySize;
  final String priceType;
  final List<int> amenityIds;
  final String? notes;
  final String? turnstileToken;

  Map<String, dynamic> toJson() => _$HoldResourceRequestModelToJson(this);
}

@JsonSerializable(createFactory: false, includeIfNull: false)
class CreateBookingRequestModel {
  const CreateBookingRequestModel({
    required this.workspaceId,
    required this.resourceId,
    required this.startTime,
    required this.endTime,
    required this.partySize,
    required this.priceType,
    this.amenityIds = const [],
    this.notes,
    this.turnstileToken,
  });

  final int workspaceId;
  final int resourceId;
  final String startTime;
  final String endTime;
  final int partySize;
  final String priceType;
  final List<int> amenityIds;
  final String? notes;
  final String? turnstileToken;

  Map<String, dynamic> toJson() => _$CreateBookingRequestModelToJson(this);
}

@JsonSerializable(createFactory: false)
class BookingAddonRequestModel {
  const BookingAddonRequestModel({required this.amenityIds});

  final List<int> amenityIds;

  Map<String, dynamic> toJson() => _$BookingAddonRequestModelToJson(this);
}

@JsonSerializable(createFactory: false, includeIfNull: false)
class CancelBookingRequestModel {
  const CancelBookingRequestModel({
    this.reason,
    this.bankName,
    this.bankBin,
    this.bankAccountNumber,
    this.bankAccountName,
  });

  final String? reason;
  final String? bankName;
  final String? bankBin;
  final String? bankAccountNumber;
  final String? bankAccountName;

  Map<String, dynamic> toJson() => _$CancelBookingRequestModelToJson(this);
}
