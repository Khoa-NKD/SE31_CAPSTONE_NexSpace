// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_personalization_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkspaceItemSuggestionModel _$WorkspaceItemSuggestionModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceItemSuggestionModel', json, ($checkedConvert) {
  final val = WorkspaceItemSuggestionModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    address: $checkedConvert('address', (v) => v as String?),
    district: $checkedConvert('district', (v) => v as String?),
    city: $checkedConvert('city', (v) => v as String?),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$ApiWorkspaceCategoryEnumMap,
        v,
        unknownValue: ApiWorkspaceCategory.unknown,
      ),
    ),
    coverImageUrl: $checkedConvert('coverImageUrl', (v) => v as String?),
    pricePerHour: $checkedConvert(
      'pricePerHour',
      (v) => (v as num?)?.toDouble(),
    ),
    rating: $checkedConvert('rating', (v) => (v as num?)?.toDouble()),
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

LocationSuggestionModel _$LocationSuggestionModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('LocationSuggestionModel', json, ($checkedConvert) {
  final val = LocationSuggestionModel(
    label: $checkedConvert('label', (v) => v as String),
    type: $checkedConvert('type', (v) => v as String),
    city: $checkedConvert('city', (v) => v as String?),
    district: $checkedConvert('district', (v) => v as String?),
  );
  return val;
});

CategorySuggestionModel _$CategorySuggestionModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CategorySuggestionModel', json, ($checkedConvert) {
  final val = CategorySuggestionModel(
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$ApiWorkspaceCategoryEnumMap,
        v,
        unknownValue: ApiWorkspaceCategory.unknown,
      ),
    ),
    label: $checkedConvert('label', (v) => v as String),
    description: $checkedConvert('description', (v) => v as String?),
  );
  return val;
});

WorkspaceSuggestionsResponseModel _$WorkspaceSuggestionsResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceSuggestionsResponseModel', json, (
  $checkedConvert,
) {
  final val = WorkspaceSuggestionsResponseModel(
    workspaces: $checkedConvert(
      'workspaces',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => WorkspaceItemSuggestionModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
    ),
    locations: $checkedConvert(
      'locations',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) =>
                    LocationSuggestionModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    ),
    categories: $checkedConvert(
      'categories',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) =>
                    CategorySuggestionModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    ),
  );
  return val;
});

SearchCalendarIntervalModel _$SearchCalendarIntervalModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SearchCalendarIntervalModel', json, ($checkedConvert) {
  final val = SearchCalendarIntervalModel(
    start: $checkedConvert('start', (v) => v as String),
    end: $checkedConvert('end', (v) => v as String),
  );
  return val;
});

SearchCalendarModel _$SearchCalendarModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SearchCalendarModel', json, ($checkedConvert) {
      final val = SearchCalendarModel(
        from: $checkedConvert('from', (v) => v as String),
        to: $checkedConvert('to', (v) => v as String),
        timezone: $checkedConvert('timezone', (v) => v as String),
        intervals: $checkedConvert(
          'intervals',
          (v) =>
              (v as List<dynamic>?)
                  ?.map(
                    (e) => SearchCalendarIntervalModel.fromJson(
                      e as Map<String, dynamic>,
                    ),
                  )
                  .toList() ??
              const [],
        ),
      );
      return val;
    });

ReviewItemModel _$ReviewItemModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ReviewItemModel', json, ($checkedConvert) {
      final val = ReviewItemModel(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        authorName: $checkedConvert('authorName', (v) => v as String),
        avatarUrl: $checkedConvert('avatarUrl', (v) => v as String?),
        rating: $checkedConvert('rating', (v) => (v as num).toInt()),
        content: $checkedConvert('content', (v) => v as String?),
        dimensionRatings: $checkedConvert(
          'dimensionRatings',
          (v) =>
              (v as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k, (e as num).toInt()),
              ) ??
              const {},
        ),
        photoUrls: $checkedConvert(
          'photoUrls',
          (v) =>
              (v as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
        ),
        organizerReply: $checkedConvert('organizerReply', (v) => v as String?),
        repliedAt: $checkedConvert('repliedAt', (v) => v as String?),
        createdAt: $checkedConvert('createdAt', (v) => v as String?),
        resourceId: $checkedConvert('resourceId', (v) => (v as num?)?.toInt()),
        resourceName: $checkedConvert('resourceName', (v) => v as String?),
        resourceCode: $checkedConvert('resourceCode', (v) => v as String?),
        helpfulCount: $checkedConvert(
          'helpfulCount',
          (v) => (v as num?)?.toInt() ?? 0,
        ),
        userHasReacted: $checkedConvert(
          'userHasReacted',
          (v) => v as bool? ?? false,
        ),
      );
      return val;
    });

ReviewSummaryResponseModel _$ReviewSummaryResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ReviewSummaryResponseModel', json, ($checkedConvert) {
  final val = ReviewSummaryResponseModel(
    averageRating: $checkedConvert(
      'averageRating',
      (v) => (v as num?)?.toDouble() ?? 0,
    ),
    totalReviews: $checkedConvert(
      'totalReviews',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    dimensionAverages: $checkedConvert(
      'dimensionAverages',
      (v) =>
          (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ) ??
          const {},
    ),
    reviews: $checkedConvert(
      'reviews',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => ReviewItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
  );
  return val;
});
