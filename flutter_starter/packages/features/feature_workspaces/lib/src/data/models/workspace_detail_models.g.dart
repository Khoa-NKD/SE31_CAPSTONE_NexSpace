// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_detail_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkspaceOperatingHourModel _$WorkspaceOperatingHourModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceOperatingHourModel', json, ($checkedConvert) {
  final val = WorkspaceOperatingHourModel(
    id: $checkedConvert('id', (v) => v as String?),
    dayOfWeek: $checkedConvert('dayOfWeek', (v) => (v as num).toInt()),
    openTime: $checkedConvert('openTime', (v) => v as String?),
    closeTime: $checkedConvert('closeTime', (v) => v as String?),
    isClosed: $checkedConvert('isClosed', (v) => v as bool? ?? false),
    is24Hours: $checkedConvert('is24Hours', (v) => v as bool? ?? false),
    closesNextDay: $checkedConvert('closesNextDay', (v) => v as bool? ?? false),
  );
  return val;
});

CancellationRuleModel _$CancellationRuleModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CancellationRuleModel', json, ($checkedConvert) {
  final val = CancellationRuleModel(
    minHoursBeforeStart: $checkedConvert(
      'minHoursBeforeStart',
      (v) => (v as num).toDouble(),
    ),
    refundPercent: $checkedConvert(
      'refundPercent',
      (v) => (v as num).toDouble(),
    ),
  );
  return val;
});

WorkspaceDetailDtoModel _$WorkspaceDetailDtoModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceDetailDtoModel', json, ($checkedConvert) {
  final val = WorkspaceDetailDtoModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$ApiWorkspaceCategoryEnumMap,
        v,
        unknownValue: ApiWorkspaceCategory.unknown,
      ),
    ),
    description: $checkedConvert('description', (v) => v as String?),
    address: $checkedConvert('address', (v) => v as String?),
    streetAddress: $checkedConvert('streetAddress', (v) => v as String?),
    district: $checkedConvert('district', (v) => v as String?),
    city: $checkedConvert('city', (v) => v as String?),
    latitude: $checkedConvert('latitude', (v) => (v as num?)?.toDouble()),
    longitude: $checkedConvert('longitude', (v) => (v as num?)?.toDouble()),
    areaSqm: $checkedConvert('areaSqm', (v) => (v as num?)?.toDouble()),
    usableAreaSqm: $checkedConvert(
      'usableAreaSqm',
      (v) => (v as num?)?.toDouble(),
    ),
    supportPhone: $checkedConvert('supportPhone', (v) => v as String?),
    supportEmail: $checkedConvert('supportEmail', (v) => v as String?),
    entryInstructions: $checkedConvert(
      'entryInstructions',
      (v) => v as String?,
    ),
    bookingConfirmationMode: $checkedConvert(
      'bookingConfirmationMode',
      (v) => $enumDecodeNullable(
        _$ApiBookingConfirmationModeEnumMap,
        v,
        unknownValue: ApiBookingConfirmationMode.unknown,
      ),
    ),
    holidayCodes: $checkedConvert(
      'holidayCodes',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    holidaySchedules: $checkedConvert(
      'holidaySchedules',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => WorkspaceHolidayScheduleModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
    ),
    holidayPeriods: $checkedConvert(
      'holidayPeriods',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => WorkspaceHolidayPeriodModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
    ),
    holidayClosure: $checkedConvert(
      'holidayClosure',
      (v) => v == null
          ? null
          : WorkspaceHolidayClosureModel.fromJson(v as Map<String, dynamic>),
    ),
    holidayCalendarThroughYear: $checkedConvert(
      'holidayCalendarThroughYear',
      (v) => (v as num?)?.toInt(),
    ),
    organizerId: $checkedConvert('organizerId', (v) => (v as num?)?.toInt()),
    organizerName: $checkedConvert('organizerName', (v) => v as String?),
    bookingCount: $checkedConvert('bookingCount', (v) => (v as num?)?.toInt()),
    totalBookings: $checkedConvert(
      'totalBookings',
      (v) => (v as num?)?.toInt(),
    ),
    operatingHours: $checkedConvert(
      'operatingHours',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => WorkspaceOperatingHourModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
    ),
    cancellationRules: $checkedConvert(
      'cancellationRules',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) =>
                    CancellationRuleModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    ),
  );
  return val;
});

const _$ApiWorkspaceCategoryEnumMap = {
  ApiWorkspaceCategory.coworkingHub: 'COWORKING_HUB',
  ApiWorkspaceCategory.businessLounge: 'BUSINESS_LOUNGE',
  ApiWorkspaceCategory.creativeStudio: 'CREATIVE_STUDIO',
  ApiWorkspaceCategory.servicedOffice: 'SERVICED_OFFICE',
  ApiWorkspaceCategory.other: 'OTHER',
  ApiWorkspaceCategory.unknown: 'unknown',
};

const _$ApiBookingConfirmationModeEnumMap = {
  ApiBookingConfirmationMode.instant: 'INSTANT',
  ApiBookingConfirmationMode.manualApproval: 'MANUAL_APPROVAL',
  ApiBookingConfirmationMode.unknown: 'unknown',
};
