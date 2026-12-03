// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_request_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CalculatePriceRequestModelToJson(
  CalculatePriceRequestModel instance,
) => <String, dynamic>{
  'workspaceId': instance.workspaceId,
  'resourceId': instance.resourceId,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'priceType': instance.priceType,
  'amenityIds': instance.amenityIds,
};

Map<String, dynamic> _$HoldResourceRequestModelToJson(
  HoldResourceRequestModel instance,
) => <String, dynamic>{
  'resourceId': instance.resourceId,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'partySize': instance.partySize,
  'priceType': instance.priceType,
  'amenityIds': instance.amenityIds,
  'notes': ?instance.notes,
  'turnstileToken': ?instance.turnstileToken,
};

Map<String, dynamic> _$CreateBookingRequestModelToJson(
  CreateBookingRequestModel instance,
) => <String, dynamic>{
  'workspaceId': instance.workspaceId,
  'resourceId': instance.resourceId,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'partySize': instance.partySize,
  'priceType': instance.priceType,
  'amenityIds': instance.amenityIds,
  'notes': ?instance.notes,
  'turnstileToken': ?instance.turnstileToken,
};

Map<String, dynamic> _$BookingAddonRequestModelToJson(
  BookingAddonRequestModel instance,
) => <String, dynamic>{'amenityIds': instance.amenityIds};

Map<String, dynamic> _$CancelBookingRequestModelToJson(
  CancelBookingRequestModel instance,
) => <String, dynamic>{
  'reason': ?instance.reason,
  'bankName': ?instance.bankName,
  'bankBin': ?instance.bankBin,
  'bankAccountNumber': ?instance.bankAccountNumber,
  'bankAccountName': ?instance.bankAccountName,
};
