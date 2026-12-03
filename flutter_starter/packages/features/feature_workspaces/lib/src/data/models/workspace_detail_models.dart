import 'package:feature_workspaces/src/data/models/workspace_dto_models.dart';
import 'package:feature_workspaces/src/data/models/workspace_enums.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:json_annotation/json_annotation.dart';

part 'workspace_detail_models.g.dart';

@JsonSerializable(createToJson: false)
class WorkspaceOperatingHourModel {
  const WorkspaceOperatingHourModel({
    this.id,
    required this.dayOfWeek,
    this.openTime,
    this.closeTime,
    this.isClosed = false,
    this.is24Hours = false,
    this.closesNextDay = false,
  });

  factory WorkspaceOperatingHourModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceOperatingHourModelFromJson(json);

  final String? id;
  final int dayOfWeek;
  final String? openTime;
  final String? closeTime;
  final bool isClosed;
  final bool is24Hours;
  final bool closesNextDay;

  WorkspaceOperatingHour toEntity() => WorkspaceOperatingHour(
    id: id,
    dayOfWeek: dayOfWeek,
    openTime: openTime,
    closeTime: closeTime,
    isClosed: isClosed,
    is24Hours: is24Hours,
    closesNextDay: closesNextDay,
  );
}

@JsonSerializable(createToJson: false)
class CancellationRuleModel {
  const CancellationRuleModel({
    required this.minHoursBeforeStart,
    required this.refundPercent,
  });

  factory CancellationRuleModel.fromJson(Map<String, dynamic> json) =>
      _$CancellationRuleModelFromJson(json);

  final double minHoursBeforeStart;
  final double refundPercent;

  CancellationRule toEntity() => CancellationRule(
    minHoursBeforeStart: minHoursBeforeStart,
    refundPercent: refundPercent,
  );
}

@JsonSerializable(createToJson: false)
class WorkspaceDetailDtoModel {
  const WorkspaceDetailDtoModel({
    required this.id,
    required this.name,
    this.category,
    this.description,
    this.address,
    this.streetAddress,
    this.district,
    this.city,
    this.latitude,
    this.longitude,
    this.areaSqm,
    this.usableAreaSqm,
    this.supportPhone,
    this.supportEmail,
    this.entryInstructions,
    this.bookingConfirmationMode,
    this.holidayCodes = const [],
    this.holidaySchedules = const [],
    this.holidayPeriods = const [],
    this.holidayClosure,
    this.holidayCalendarThroughYear,
    this.organizerId,
    this.organizerName,
    this.bookingCount,
    this.totalBookings,
    this.operatingHours = const [],
    this.cancellationRules = const [],
  });

  factory WorkspaceDetailDtoModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceDetailDtoModelFromJson(json);

  final int id;
  final String name;
  @JsonKey(unknownEnumValue: ApiWorkspaceCategory.unknown)
  final ApiWorkspaceCategory? category;
  final String? description;
  final String? address;
  final String? streetAddress;
  final String? district;
  final String? city;
  final double? latitude;
  final double? longitude;
  final double? areaSqm;
  final double? usableAreaSqm;
  final String? supportPhone;
  final String? supportEmail;
  final String? entryInstructions;
  @JsonKey(unknownEnumValue: ApiBookingConfirmationMode.unknown)
  final ApiBookingConfirmationMode? bookingConfirmationMode;
  final List<String> holidayCodes;
  final List<WorkspaceHolidayScheduleModel> holidaySchedules;
  final List<WorkspaceHolidayPeriodModel> holidayPeriods;
  final WorkspaceHolidayClosureModel? holidayClosure;
  final int? holidayCalendarThroughYear;
  final int? organizerId;
  final String? organizerName;
  final int? bookingCount;
  final int? totalBookings;
  final List<WorkspaceOperatingHourModel> operatingHours;
  final List<CancellationRuleModel> cancellationRules;

  WorkspaceDetail toEntity() => WorkspaceDetail(
    id: id,
    name: name,
    category: mapWorkspaceCategory(category),
    description: description,
    address: address,
    streetAddress: streetAddress,
    district: district,
    city: city,
    latitude: latitude,
    longitude: longitude,
    areaSqm: areaSqm,
    usableAreaSqm: usableAreaSqm,
    supportPhone: supportPhone,
    supportEmail: supportEmail,
    entryInstructions: entryInstructions,
    bookingConfirmationMode: mapConfirmationMode(bookingConfirmationMode),
    holidayCodes: holidayCodes,
    holidaySchedules: holidaySchedules.map((e) => e.toEntity()).toList(),
    holidayPeriods: holidayPeriods.map((e) => e.toEntity()).toList(),
    holidayClosure: holidayClosure?.toEntity(),
    holidayCalendarThroughYear: holidayCalendarThroughYear,
    organizerId: organizerId,
    organizerName: organizerName,
    bookingCount: bookingCount,
    totalBookings: totalBookings,
    operatingHours: operatingHours.map((e) => e.toEntity()).toList(),
    cancellationRules: cancellationRules.map((e) => e.toEntity()).toList(),
  );
}
