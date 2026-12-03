// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_dto_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkspaceHolidayScheduleModel _$WorkspaceHolidayScheduleModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceHolidayScheduleModel', json, ($checkedConvert) {
  final val = WorkspaceHolidayScheduleModel(
    code: $checkedConvert('code', (v) => v as String),
    startDate: $checkedConvert('startDate', (v) => v as String),
    endDate: $checkedConvert('endDate', (v) => v as String),
  );
  return val;
});

WorkspaceHolidayPeriodModel _$WorkspaceHolidayPeriodModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceHolidayPeriodModel', json, ($checkedConvert) {
  final val = WorkspaceHolidayPeriodModel(
    code: $checkedConvert('code', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    start: $checkedConvert('start', (v) => v as String),
    end: $checkedConvert('end', (v) => v as String),
  );
  return val;
});

WorkspaceHolidayClosureModel _$WorkspaceHolidayClosureModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceHolidayClosureModel', json, ($checkedConvert) {
  final val = WorkspaceHolidayClosureModel(
    names: $checkedConvert(
      'names',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    start: $checkedConvert('start', (v) => v as String),
    end: $checkedConvert('end', (v) => v as String),
    reopensAt: $checkedConvert('reopensAt', (v) => v as String?),
  );
  return val;
});

WorkspaceDtoModel _$WorkspaceDtoModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceDtoModel', json, ($checkedConvert) {
  final val = WorkspaceDtoModel(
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
    distanceKm: $checkedConvert('distanceKm', (v) => (v as num?)?.toDouble()),
    areaSqm: $checkedConvert('areaSqm', (v) => (v as num?)?.toDouble()),
    usableAreaSqm: $checkedConvert(
      'usableAreaSqm',
      (v) => (v as num?)?.toDouble(),
    ),
    supportPhone: $checkedConvert('supportPhone', (v) => v as String?),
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
    featuredOrder: $checkedConvert(
      'featuredOrder',
      (v) => (v as num?)?.toInt(),
    ),
    organizerId: $checkedConvert('organizerId', (v) => (v as num?)?.toInt()),
    organizerName: $checkedConvert('organizerName', (v) => v as String?),
    bookingCount: $checkedConvert('bookingCount', (v) => (v as num?)?.toInt()),
    totalBookings: $checkedConvert(
      'totalBookings',
      (v) => (v as num?)?.toInt(),
    ),
    pricePerHour: $checkedConvert(
      'pricePerHour',
      (v) => (v as num?)?.toDouble(),
    ),
    rating: $checkedConvert('rating', (v) => (v as num?)?.toDouble()),
    reviewsCount: $checkedConvert('reviewsCount', (v) => (v as num?)?.toInt()),
    coverImageUrl: $checkedConvert('coverImageUrl', (v) => v as String?),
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
