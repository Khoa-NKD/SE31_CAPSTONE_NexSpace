import 'package:feature_workspaces/src/data/models/workspace_enums.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:json_annotation/json_annotation.dart';

part 'personalization_models.g.dart';

@JsonSerializable(createToJson: false)
class FavoriteWorkspaceModel {
  const FavoriteWorkspaceModel({
    required this.workspaceId,
    required this.name,
    this.category,
    this.district,
    this.city,
    this.address,
    this.bookingConfirmationMode,
    this.pricePerHour,
    this.rating,
    this.reviewsCount,
    this.coverImageUrl,
  });

  factory FavoriteWorkspaceModel.fromJson(Map<String, dynamic> json) =>
      _$FavoriteWorkspaceModelFromJson(json);

  final int workspaceId;
  final String name;
  @JsonKey(unknownEnumValue: ApiWorkspaceCategory.unknown)
  final ApiWorkspaceCategory? category;
  final String? district;
  final String? city;
  final String? address;
  @JsonKey(unknownEnumValue: ApiBookingConfirmationMode.unknown)
  final ApiBookingConfirmationMode? bookingConfirmationMode;
  final double? pricePerHour;
  final double? rating;
  final int? reviewsCount;
  final String? coverImageUrl;

  WorkspaceSummary toEntity() => WorkspaceSummary(
    id: workspaceId,
    name: name,
    category: mapWorkspaceCategory(category),
    district: district,
    city: city,
    address: address,
    bookingConfirmationMode: mapConfirmationMode(bookingConfirmationMode),
    pricePerHour: pricePerHour,
    rating: rating,
    reviewsCount: reviewsCount,
    coverImageUrl: coverImageUrl,
  );
}

@JsonSerializable(createToJson: false)
class FavoriteToggleResponseModel {
  const FavoriteToggleResponseModel({
    required this.workspaceId,
    this.isFavorited = false,
  });

  factory FavoriteToggleResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FavoriteToggleResponseModelFromJson(json);

  final int workspaceId;
  final bool isFavorited;
}

@JsonSerializable(includeIfNull: false)
class SavedSearchCriteriaModel {
  const SavedSearchCriteriaModel({
    this.search,
    this.category,
    this.city,
    this.district,
    this.minPrice,
    this.maxPrice,
    this.amenityIds = const [],
    this.seatTypes = const [],
    this.minRating,
    this.sortBy,
    this.sortOrder,
  });

  factory SavedSearchCriteriaModel.fromJson(Map<String, dynamic> json) =>
      _$SavedSearchCriteriaModelFromJson(json);

  factory SavedSearchCriteriaModel.fromEntity(SavedSearchCriteria entity) =>
      SavedSearchCriteriaModel(
        search: entity.search,
        category: entity.category,
        city: entity.city,
        district: entity.district,
        minPrice: entity.minPrice,
        maxPrice: entity.maxPrice,
        amenityIds: entity.amenityIds,
        seatTypes: entity.seatTypes,
        minRating: entity.minRating,
        sortBy: entity.sortBy,
        sortOrder: entity.sortOrder,
      );

  final String? search;
  final String? category;
  final String? city;
  final String? district;
  final double? minPrice;
  final double? maxPrice;
  final List<int> amenityIds;
  final List<String> seatTypes;
  final double? minRating;
  final String? sortBy;
  final String? sortOrder;

  Map<String, dynamic> toJson() => _$SavedSearchCriteriaModelToJson(this);

  SavedSearchCriteria toEntity() => SavedSearchCriteria(
    search: search,
    category: category,
    city: city,
    district: district,
    minPrice: minPrice,
    maxPrice: maxPrice,
    amenityIds: amenityIds,
    seatTypes: seatTypes,
    minRating: minRating,
    sortBy: sortBy,
    sortOrder: sortOrder,
  );
}

@JsonSerializable(createFactory: false)
class CreateSavedSearchRequestModel {
  const CreateSavedSearchRequestModel({
    required this.name,
    required this.criteria,
  });

  final String name;
  final SavedSearchCriteriaModel criteria;

  Map<String, dynamic> toJson() => _$CreateSavedSearchRequestModelToJson(this);
}

@JsonSerializable(createToJson: false)
class SavedSearchFilterModel {
  const SavedSearchFilterModel({
    required this.id,
    required this.name,
    required this.criteria,
    this.createdAt,
  });

  factory SavedSearchFilterModel.fromJson(Map<String, dynamic> json) =>
      _$SavedSearchFilterModelFromJson(json);

  final int id;
  final String name;
  final SavedSearchCriteriaModel criteria;
  final String? createdAt;

  SavedSearchFilter toEntity() => SavedSearchFilter(
    id: id,
    name: name,
    criteria: criteria.toEntity(),
    createdAt: createdAt,
  );
}

@JsonSerializable(createToJson: false)
class PersonalPreferenceSummaryModel {
  const PersonalPreferenceSummaryModel({
    this.districts = const [],
    this.amenityIds = const [],
    this.budgetMin,
    this.budgetMax,
    this.resourceCategory,
    this.noiseLevel,
    this.purpose,
  });

  factory PersonalPreferenceSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$PersonalPreferenceSummaryModelFromJson(json);

  final List<String> districts;
  final List<int> amenityIds;
  final double? budgetMin;
  final double? budgetMax;
  final String? resourceCategory;
  final String? noiseLevel;
  final String? purpose;

  WorkspacePersonalPreferences toEntity() => WorkspacePersonalPreferences(
    districts: districts,
    amenityIds: amenityIds,
    budgetMin: budgetMin,
    budgetMax: budgetMax,
    resourceCategory: resourceCategory,
    noiseLevel: noiseLevel,
    purpose: purpose,
  );
}
