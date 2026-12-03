import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:json_annotation/json_annotation.dart';

enum ApiWorkspaceCategory {
  @JsonValue('COWORKING_HUB')
  coworkingHub,
  @JsonValue('BUSINESS_LOUNGE')
  businessLounge,
  @JsonValue('CREATIVE_STUDIO')
  creativeStudio,
  @JsonValue('SERVICED_OFFICE')
  servicedOffice,
  @JsonValue('OTHER')
  other,
  unknown,
}

enum ApiBookingConfirmationMode {
  @JsonValue('INSTANT')
  instant,
  @JsonValue('MANUAL_APPROVAL')
  manualApproval,
  unknown,
}

enum ApiResourceCategory {
  @JsonValue('DESK')
  desk,
  @JsonValue('ROOM')
  room,
  unknown,
}

enum ApiAmenityCategory {
  @JsonValue('TECH')
  tech,
  @JsonValue('COMFORT')
  comfort,
  @JsonValue('SPACE')
  space,
  unknown,
}

WorkspaceCategory mapWorkspaceCategory(ApiWorkspaceCategory? raw) =>
    switch (raw) {
      ApiWorkspaceCategory.coworkingHub => WorkspaceCategory.coworkingHub,
      ApiWorkspaceCategory.businessLounge => WorkspaceCategory.businessLounge,
      ApiWorkspaceCategory.creativeStudio => WorkspaceCategory.creativeStudio,
      ApiWorkspaceCategory.servicedOffice => WorkspaceCategory.servicedOffice,
      ApiWorkspaceCategory.other ||
      ApiWorkspaceCategory.unknown ||
      null => WorkspaceCategory.other,
    };

String workspaceCategoryToQuery(WorkspaceCategory value) => switch (value) {
  WorkspaceCategory.coworkingHub => 'COWORKING_HUB',
  WorkspaceCategory.businessLounge => 'BUSINESS_LOUNGE',
  WorkspaceCategory.creativeStudio => 'CREATIVE_STUDIO',
  WorkspaceCategory.servicedOffice => 'SERVICED_OFFICE',
  WorkspaceCategory.other => 'OTHER',
};

BookingConfirmationMode mapConfirmationMode(ApiBookingConfirmationMode? raw) =>
    switch (raw) {
      ApiBookingConfirmationMode.manualApproval =>
        BookingConfirmationMode.manualApproval,
      ApiBookingConfirmationMode.instant ||
      ApiBookingConfirmationMode.unknown ||
      null => BookingConfirmationMode.instant,
    };

AmenityCategoryType mapAmenityCategory(ApiAmenityCategory? raw) =>
    switch (raw) {
      ApiAmenityCategory.tech => AmenityCategoryType.tech,
      ApiAmenityCategory.space => AmenityCategoryType.space,
      ApiAmenityCategory.comfort ||
      ApiAmenityCategory.unknown ||
      null => AmenityCategoryType.comfort,
    };

ResourceCategoryType mapResourceCategory(ApiResourceCategory? raw) =>
    switch (raw) {
      ApiResourceCategory.room => ResourceCategoryType.room,
      ApiResourceCategory.desk ||
      ApiResourceCategory.unknown ||
      null => ResourceCategoryType.desk,
    };
