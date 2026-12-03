import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace_detail.freezed.dart';

@freezed
abstract class WorkspaceOperatingHour with _$WorkspaceOperatingHour {
  const factory WorkspaceOperatingHour({
    String? id,
    required int dayOfWeek,
    String? openTime,
    String? closeTime,
    @Default(false) bool isClosed,
    @Default(false) bool is24Hours,
    @Default(false) bool closesNextDay,
  }) = _WorkspaceOperatingHour;
}

@freezed
abstract class CancellationRule with _$CancellationRule {
  const factory CancellationRule({
    required double minHoursBeforeStart,
    required double refundPercent,
  }) = _CancellationRule;
}

@freezed
abstract class WorkspaceMediaItem with _$WorkspaceMediaItem {
  const factory WorkspaceMediaItem({
    required int id,
    required int workspaceId,
    required String url,
    @Default('IMAGE') String mediaType,
    @Default(false) bool cover,
    @Default(0) int displayOrder,
  }) = _WorkspaceMediaItem;
}

@freezed
abstract class WorkspaceAmenityItem with _$WorkspaceAmenityItem {
  const factory WorkspaceAmenityItem({
    required int id,
    required int workspaceId,
    required int amenityId,
    required String name,
    @Default(AmenityCategoryType.comfort) AmenityCategoryType category,
    String? icon,
    String? description,
    double? addonPricePerHour,
    @Default(true) bool isComplimentary,
  }) = _WorkspaceAmenityItem;
}

@freezed
abstract class AmenityCatalogItem with _$AmenityCatalogItem {
  const factory AmenityCatalogItem({
    required int id,
    required String name,
    @Default(AmenityCategoryType.comfort) AmenityCategoryType category,
    String? icon,
    String? description,
  }) = _AmenityCatalogItem;
}

@freezed
abstract class WorkspaceResourcePreview with _$WorkspaceResourcePreview {
  const factory WorkspaceResourcePreview({
    required int id,
    required String code,
    required String name,
    required ResourceCategoryType category,
    @Default(true) bool selectable,
    int? capacity,
    String? typeName,
    double? pricePerHour,
    String? zoneName,
  }) = _WorkspaceResourcePreview;
}

@freezed
abstract class WorkspaceFloorSummary with _$WorkspaceFloorSummary {
  const factory WorkspaceFloorSummary({
    required int id,
    required String name,
    @Default(<WorkspaceResourcePreview>[])
    List<WorkspaceResourcePreview> resources,
  }) = _WorkspaceFloorSummary;
}

@freezed
abstract class WorkspaceDetail with _$WorkspaceDetail {
  const factory WorkspaceDetail({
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
    double? areaSqm,
    double? usableAreaSqm,
    String? supportPhone,
    String? supportEmail,
    String? entryInstructions,
    @Default(BookingConfirmationMode.instant)
    BookingConfirmationMode bookingConfirmationMode,
    @Default(<String>[]) List<String> holidayCodes,
    @Default(<WorkspaceHolidaySchedule>[])
    List<WorkspaceHolidaySchedule> holidaySchedules,
    @Default(<WorkspaceHolidayPeriod>[])
    List<WorkspaceHolidayPeriod> holidayPeriods,
    WorkspaceHolidayClosure? holidayClosure,
    int? holidayCalendarThroughYear,
    int? organizerId,
    String? organizerName,
    int? bookingCount,
    int? totalBookings,
    @Default(<WorkspaceOperatingHour>[])
    List<WorkspaceOperatingHour> operatingHours,
    @Default(<CancellationRule>[]) List<CancellationRule> cancellationRules,
  }) = _WorkspaceDetail;
}
