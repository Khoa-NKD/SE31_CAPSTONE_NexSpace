import 'package:feature_workspaces/src/data/models/workspace_enums.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:json_annotation/json_annotation.dart';

part 'search_personalization_models.g.dart';

@JsonSerializable(createToJson: false)
class WorkspaceItemSuggestionModel {
  const WorkspaceItemSuggestionModel({
    required this.id,
    required this.name,
    this.address,
    this.district,
    this.city,
    this.category,
    this.coverImageUrl,
    this.pricePerHour,
    this.rating,
  });

  factory WorkspaceItemSuggestionModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceItemSuggestionModelFromJson(json);

  final int id;
  final String name;
  final String? address;
  final String? district;
  final String? city;
  @JsonKey(unknownEnumValue: ApiWorkspaceCategory.unknown)
  final ApiWorkspaceCategory? category;
  final String? coverImageUrl;
  final double? pricePerHour;
  final double? rating;

  WorkspaceItemSuggestion toEntity() => WorkspaceItemSuggestion(
    id: id,
    name: name,
    address: address,
    district: district,
    city: city,
    category: category == null ? null : mapWorkspaceCategory(category),
    coverImageUrl: coverImageUrl,
    pricePerHour: pricePerHour,
    rating: rating,
  );
}

@JsonSerializable(createToJson: false)
class LocationSuggestionModel {
  const LocationSuggestionModel({
    required this.label,
    required this.type,
    this.city,
    this.district,
  });

  factory LocationSuggestionModel.fromJson(Map<String, dynamic> json) =>
      _$LocationSuggestionModelFromJson(json);

  final String label;
  final String type;
  final String? city;
  final String? district;

  LocationSuggestion toEntity() => LocationSuggestion(
    label: label,
    type: type,
    city: city,
    district: district,
  );
}

@JsonSerializable(createToJson: false)
class CategorySuggestionModel {
  const CategorySuggestionModel({
    this.category,
    required this.label,
    this.description,
  });

  factory CategorySuggestionModel.fromJson(Map<String, dynamic> json) =>
      _$CategorySuggestionModelFromJson(json);

  @JsonKey(unknownEnumValue: ApiWorkspaceCategory.unknown)
  final ApiWorkspaceCategory? category;
  final String label;
  final String? description;

  CategorySuggestion toEntity() => CategorySuggestion(
    category: mapWorkspaceCategory(category),
    label: label,
    description: description,
  );
}

@JsonSerializable(createToJson: false)
class WorkspaceSuggestionsResponseModel {
  const WorkspaceSuggestionsResponseModel({
    this.workspaces = const [],
    this.locations = const [],
    this.categories = const [],
  });

  factory WorkspaceSuggestionsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$WorkspaceSuggestionsResponseModelFromJson(json);

  final List<WorkspaceItemSuggestionModel> workspaces;
  final List<LocationSuggestionModel> locations;
  final List<CategorySuggestionModel> categories;

  WorkspaceSuggestions toEntity() => WorkspaceSuggestions(
    workspaces: workspaces.map((e) => e.toEntity()).toList(),
    locations: locations.map((e) => e.toEntity()).toList(),
    categories: categories.map((e) => e.toEntity()).toList(),
  );
}

@JsonSerializable(createToJson: false)
class SearchCalendarIntervalModel {
  const SearchCalendarIntervalModel({required this.start, required this.end});

  factory SearchCalendarIntervalModel.fromJson(Map<String, dynamic> json) =>
      _$SearchCalendarIntervalModelFromJson(json);

  final String start;
  final String end;

  SearchCalendarInterval toEntity() =>
      SearchCalendarInterval(start: start, end: end);
}

@JsonSerializable(createToJson: false)
class SearchCalendarModel {
  const SearchCalendarModel({
    required this.from,
    required this.to,
    required this.timezone,
    this.intervals = const [],
  });

  factory SearchCalendarModel.fromJson(Map<String, dynamic> json) =>
      _$SearchCalendarModelFromJson(json);

  final String from;
  final String to;
  final String timezone;
  final List<SearchCalendarIntervalModel> intervals;

  SearchCalendarResult toEntity() => SearchCalendarResult(
    from: from,
    to: to,
    timezone: timezone,
    intervals: intervals.map((e) => e.toEntity()).toList(),
  );
}

@JsonSerializable(createToJson: false)
class ReviewItemModel {
  const ReviewItemModel({
    required this.id,
    required this.authorName,
    this.avatarUrl,
    required this.rating,
    this.content,
    this.dimensionRatings = const {},
    this.photoUrls = const [],
    this.organizerReply,
    this.repliedAt,
    this.createdAt,
    this.resourceId,
    this.resourceName,
    this.resourceCode,
    this.helpfulCount = 0,
    this.userHasReacted = false,
  });

  factory ReviewItemModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewItemModelFromJson(json);

  final int id;
  final String authorName;
  final String? avatarUrl;
  final int rating;
  final String? content;
  final Map<String, int> dimensionRatings;
  final List<String> photoUrls;
  final String? organizerReply;
  final String? repliedAt;
  final String? createdAt;
  final int? resourceId;
  final String? resourceName;
  final String? resourceCode;
  final int helpfulCount;
  final bool userHasReacted;

  WorkspaceReviewItem toEntity() => WorkspaceReviewItem(
    id: id,
    authorName: authorName,
    avatarUrl: avatarUrl,
    rating: rating,
    content: content,
    dimensionRatings: dimensionRatings,
    photoUrls: photoUrls,
    organizerReply: organizerReply,
    repliedAt: repliedAt,
    createdAt: createdAt,
    resourceId: resourceId,
    resourceName: resourceName,
    resourceCode: resourceCode,
    helpfulCount: helpfulCount,
    userHasReacted: userHasReacted,
  );
}

@JsonSerializable(createToJson: false)
class ReviewSummaryResponseModel {
  const ReviewSummaryResponseModel({
    this.averageRating = 0,
    this.totalReviews = 0,
    this.dimensionAverages = const {},
    this.reviews = const [],
  });

  factory ReviewSummaryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewSummaryResponseModelFromJson(json);

  final double averageRating;
  final int totalReviews;
  final Map<String, double> dimensionAverages;
  final List<ReviewItemModel> reviews;

  WorkspaceReviewsSummary toEntity() => WorkspaceReviewsSummary(
    averageRating: averageRating,
    totalReviews: totalReviews,
    dimensionAverages: dimensionAverages,
    reviews: reviews.map((e) => e.toEntity()).toList(),
  );
}
