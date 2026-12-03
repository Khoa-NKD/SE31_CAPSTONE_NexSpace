import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace_summary.freezed.dart';

enum WorkspaceCategory {
  coworkingHub,
  businessLounge,
  creativeStudio,
  servicedOffice,
  other,
}

enum BookingConfirmationMode { instant, manualApproval }

enum ResourceCategoryType { desk, room }

enum AmenityCategoryType { tech, comfort, space }

@freezed
abstract class WorkspaceHolidayPeriod with _$WorkspaceHolidayPeriod {
  const factory WorkspaceHolidayPeriod({
    required String code,
    required String name,
    required String start,
    required String end,
  }) = _WorkspaceHolidayPeriod;
}

@freezed
abstract class WorkspaceHolidaySchedule with _$WorkspaceHolidaySchedule {
  const factory WorkspaceHolidaySchedule({
    required String code,
    required String startDate,
    required String endDate,
  }) = _WorkspaceHolidaySchedule;
}

@freezed
abstract class WorkspaceHolidayClosure with _$WorkspaceHolidayClosure {
  const factory WorkspaceHolidayClosure({
    @Default(<String>[]) List<String> names,
    required String start,
    required String end,
    String? reopensAt,
  }) = _WorkspaceHolidayClosure;
}

@freezed
abstract class WorkspaceSummary with _$WorkspaceSummary {
  const factory WorkspaceSummary({
    required int id,
    required String name,
    @Default(WorkspaceCategory.other) WorkspaceCategory category,
    String? description,
    String? address,
    String? streetAddress,
    String? district,
    String? city,
    double? latitude,
    double? longitude,
    double? distanceKm,
    double? areaSqm,
    double? usableAreaSqm,
    String? supportPhone,
    @Default(BookingConfirmationMode.instant)
    BookingConfirmationMode bookingConfirmationMode,
    @Default(<String>[]) List<String> holidayCodes,
    @Default(<WorkspaceHolidaySchedule>[])
    List<WorkspaceHolidaySchedule> holidaySchedules,
    @Default(<WorkspaceHolidayPeriod>[])
    List<WorkspaceHolidayPeriod> holidayPeriods,
    WorkspaceHolidayClosure? holidayClosure,
    int? holidayCalendarThroughYear,
    int? featuredOrder,
    int? organizerId,
    String? organizerName,
    int? bookingCount,
    int? totalBookings,
    double? pricePerHour,
    double? rating,
    int? reviewsCount,
    String? coverImageUrl,
  }) = _WorkspaceSummary;
}
