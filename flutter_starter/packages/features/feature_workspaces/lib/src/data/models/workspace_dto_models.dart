import 'package:feature_workspaces/src/data/models/workspace_enums.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:json_annotation/json_annotation.dart';

part 'workspace_dto_models.g.dart';

@JsonSerializable(createToJson: false)
class WorkspaceHolidayScheduleModel {
  const WorkspaceHolidayScheduleModel({
    required this.code,
    required this.startDate,
    required this.endDate,
  });

  factory WorkspaceHolidayScheduleModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceHolidayScheduleModelFromJson(json);

  final String code;
  final String startDate;
  final String endDate;

  WorkspaceHolidaySchedule toEntity() => WorkspaceHolidaySchedule(
    code: code,
    startDate: startDate,
    endDate: endDate,
  );
}

@JsonSerializable(createToJson: false)
class WorkspaceHolidayPeriodModel {
  const WorkspaceHolidayPeriodModel({
    required this.code,
    required this.name,
    required this.start,
    required this.end,
  });

  factory WorkspaceHolidayPeriodModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceHolidayPeriodModelFromJson(json);

  final String code;
  final String name;
  final String start;
  final String end;

  WorkspaceHolidayPeriod toEntity() =>
      WorkspaceHolidayPeriod(code: code, name: name, start: start, end: end);
}

@JsonSerializable(createToJson: false)
class WorkspaceHolidayClosureModel {
  const WorkspaceHolidayClosureModel({
    this.names = const [],
    required this.start,
    required this.end,
    this.reopensAt,
  });

  factory WorkspaceHolidayClosureModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceHolidayClosureModelFromJson(json);

  final List<String> names;
  final String start;
  final String end;
  final String? reopensAt;

  WorkspaceHolidayClosure toEntity() => WorkspaceHolidayClosure(
    names: names,
    start: start,
    end: end,
    reopensAt: reopensAt,
  );
}

@JsonSerializable(createToJson: false)
class WorkspaceDtoModel {
  const WorkspaceDtoModel({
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
    this.distanceKm,
    this.areaSqm,
    this.usableAreaSqm,
    this.supportPhone,
    this.bookingConfirmationMode,
    this.holidayCodes = const [],
    this.holidaySchedules = const [],
    this.holidayPeriods = const [],
    this.holidayClosure,
    this.holidayCalendarThroughYear,
    this.featuredOrder,
    this.organizerId,
    this.organizerName,
    this.bookingCount,
    this.totalBookings,
    this.pricePerHour,
    this.rating,
    this.reviewsCount,
    this.coverImageUrl,
  });

  factory WorkspaceDtoModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceDtoModelFromJson(json);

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
  final double? distanceKm;
  final double? areaSqm;
  final double? usableAreaSqm;
  final String? supportPhone;
  @JsonKey(unknownEnumValue: ApiBookingConfirmationMode.unknown)
  final ApiBookingConfirmationMode? bookingConfirmationMode;
  final List<String> holidayCodes;
  final List<WorkspaceHolidayScheduleModel> holidaySchedules;
  final List<WorkspaceHolidayPeriodModel> holidayPeriods;
  final WorkspaceHolidayClosureModel? holidayClosure;
  final int? holidayCalendarThroughYear;
  final int? featuredOrder;
  final int? organizerId;
  final String? organizerName;
  final int? bookingCount;
  final int? totalBookings;
  final double? pricePerHour;
  final double? rating;
  final int? reviewsCount;
  final String? coverImageUrl;

  WorkspaceSummary toEntity() => WorkspaceSummary(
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
    distanceKm: distanceKm,
    areaSqm: areaSqm,
    usableAreaSqm: usableAreaSqm,
    supportPhone: supportPhone,
    bookingConfirmationMode: mapConfirmationMode(bookingConfirmationMode),
    holidayCodes: holidayCodes,
    holidaySchedules: holidaySchedules.map((e) => e.toEntity()).toList(),
    holidayPeriods: holidayPeriods.map((e) => e.toEntity()).toList(),
    holidayClosure: holidayClosure?.toEntity(),
    holidayCalendarThroughYear: holidayCalendarThroughYear,
    featuredOrder: featuredOrder,
    organizerId: organizerId,
    organizerName: organizerName,
    bookingCount: bookingCount,
    totalBookings: totalBookings,
    pricePerHour: pricePerHour,
    rating: rating,
    reviewsCount: reviewsCount,
    coverImageUrl: coverImageUrl,
  );
}
