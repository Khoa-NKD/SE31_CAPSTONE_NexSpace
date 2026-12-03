// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personalization_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteWorkspaceModel _$FavoriteWorkspaceModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FavoriteWorkspaceModel', json, ($checkedConvert) {
  final val = FavoriteWorkspaceModel(
    workspaceId: $checkedConvert('workspaceId', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$ApiWorkspaceCategoryEnumMap,
        v,
        unknownValue: ApiWorkspaceCategory.unknown,
      ),
    ),
    district: $checkedConvert('district', (v) => v as String?),
    city: $checkedConvert('city', (v) => v as String?),
    address: $checkedConvert('address', (v) => v as String?),
    bookingConfirmationMode: $checkedConvert(
      'bookingConfirmationMode',
      (v) => $enumDecodeNullable(
        _$ApiBookingConfirmationModeEnumMap,
        v,
        unknownValue: ApiBookingConfirmationMode.unknown,
      ),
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

FavoriteToggleResponseModel _$FavoriteToggleResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FavoriteToggleResponseModel', json, ($checkedConvert) {
  final val = FavoriteToggleResponseModel(
    workspaceId: $checkedConvert('workspaceId', (v) => (v as num).toInt()),
    isFavorited: $checkedConvert('isFavorited', (v) => v as bool? ?? false),
  );
  return val;
});

SavedSearchCriteriaModel _$SavedSearchCriteriaModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SavedSearchCriteriaModel', json, ($checkedConvert) {
  final val = SavedSearchCriteriaModel(
    search: $checkedConvert('search', (v) => v as String?),
    category: $checkedConvert('category', (v) => v as String?),
    city: $checkedConvert('city', (v) => v as String?),
    district: $checkedConvert('district', (v) => v as String?),
    minPrice: $checkedConvert('minPrice', (v) => (v as num?)?.toDouble()),
    maxPrice: $checkedConvert('maxPrice', (v) => (v as num?)?.toDouble()),
    amenityIds: $checkedConvert(
      'amenityIds',
      (v) =>
          (v as List<dynamic>?)?.map((e) => (e as num).toInt()).toList() ??
          const [],
    ),
    seatTypes: $checkedConvert(
      'seatTypes',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    minRating: $checkedConvert('minRating', (v) => (v as num?)?.toDouble()),
    sortBy: $checkedConvert('sortBy', (v) => v as String?),
    sortOrder: $checkedConvert('sortOrder', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$SavedSearchCriteriaModelToJson(
  SavedSearchCriteriaModel instance,
) => <String, dynamic>{
  'search': ?instance.search,
  'category': ?instance.category,
  'city': ?instance.city,
  'district': ?instance.district,
  'minPrice': ?instance.minPrice,
  'maxPrice': ?instance.maxPrice,
  'amenityIds': instance.amenityIds,
  'seatTypes': instance.seatTypes,
  'minRating': ?instance.minRating,
  'sortBy': ?instance.sortBy,
  'sortOrder': ?instance.sortOrder,
};

Map<String, dynamic> _$CreateSavedSearchRequestModelToJson(
  CreateSavedSearchRequestModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'criteria': instance.criteria.toJson(),
};

SavedSearchFilterModel _$SavedSearchFilterModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SavedSearchFilterModel', json, ($checkedConvert) {
  final val = SavedSearchFilterModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    criteria: $checkedConvert(
      'criteria',
      (v) => SavedSearchCriteriaModel.fromJson(v as Map<String, dynamic>),
    ),
    createdAt: $checkedConvert('createdAt', (v) => v as String?),
  );
  return val;
});

PersonalPreferenceSummaryModel _$PersonalPreferenceSummaryModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PersonalPreferenceSummaryModel', json, ($checkedConvert) {
  final val = PersonalPreferenceSummaryModel(
    districts: $checkedConvert(
      'districts',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    amenityIds: $checkedConvert(
      'amenityIds',
      (v) =>
          (v as List<dynamic>?)?.map((e) => (e as num).toInt()).toList() ??
          const [],
    ),
    budgetMin: $checkedConvert('budgetMin', (v) => (v as num?)?.toDouble()),
    budgetMax: $checkedConvert('budgetMax', (v) => (v as num?)?.toDouble()),
    resourceCategory: $checkedConvert('resourceCategory', (v) => v as String?),
    noiseLevel: $checkedConvert('noiseLevel', (v) => v as String?),
    purpose: $checkedConvert('purpose', (v) => v as String?),
  );
  return val;
});
