import 'package:feature_workspaces/src/data/models/workspace_enums.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:json_annotation/json_annotation.dart';

part 'workspace_resource_models.g.dart';

@JsonSerializable(createToJson: false)
class WorkspaceMediaModel {
  const WorkspaceMediaModel({
    required this.id,
    required this.workspaceId,
    required this.url,
    this.mediaType = 'IMAGE',
    this.cover = false,
    this.isCover,
    this.displayOrder = 0,
  });

  factory WorkspaceMediaModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceMediaModelFromJson(json);

  final int id;
  final int workspaceId;
  final String url;
  final String mediaType;
  final bool cover;
  final bool? isCover;
  final int displayOrder;

  WorkspaceMediaItem toEntity() => WorkspaceMediaItem(
    id: id,
    workspaceId: workspaceId,
    url: url,
    mediaType: mediaType,
    cover: isCover ?? cover,
    displayOrder: displayOrder,
  );
}

@JsonSerializable(createToJson: false)
class WorkspaceAmenityModel {
  const WorkspaceAmenityModel({
    required this.id,
    required this.workspaceId,
    required this.amenityId,
    required this.name,
    this.category,
    this.icon,
    this.description,
    this.addonPricePerHour,
    this.isComplimentary = true,
  });

  factory WorkspaceAmenityModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceAmenityModelFromJson(json);

  final int id;
  final int workspaceId;
  final int amenityId;
  final String name;
  @JsonKey(unknownEnumValue: ApiAmenityCategory.unknown)
  final ApiAmenityCategory? category;
  final String? icon;
  final String? description;
  final double? addonPricePerHour;
  final bool isComplimentary;

  WorkspaceAmenityItem toEntity() => WorkspaceAmenityItem(
    id: id,
    workspaceId: workspaceId,
    amenityId: amenityId,
    name: name,
    category: mapAmenityCategory(category),
    icon: icon,
    description: description,
    addonPricePerHour: addonPricePerHour,
    isComplimentary: isComplimentary,
  );
}

@JsonSerializable(createToJson: false)
class AmenityResponseModel {
  const AmenityResponseModel({
    required this.id,
    required this.name,
    this.category,
    this.icon,
    this.description,
    this.active = true,
  });

  factory AmenityResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AmenityResponseModelFromJson(json);

  final int id;
  final String name;
  @JsonKey(unknownEnumValue: ApiAmenityCategory.unknown)
  final ApiAmenityCategory? category;
  final String? icon;
  final String? description;
  final bool active;

  AmenityCatalogItem toEntity() => AmenityCatalogItem(
    id: id,
    name: name,
    category: mapAmenityCategory(category),
    icon: icon,
    description: description,
  );
}

@JsonSerializable(createToJson: false)
class FloorObjectViewModel {
  const FloorObjectViewModel({
    required this.id,
    required this.code,
    required this.name,
    this.category,
    this.selectable = true,
    this.capacity,
    this.typeName,
    this.pricePerHour,
    this.zoneName,
  });

  factory FloorObjectViewModel.fromJson(Map<String, dynamic> json) =>
      _$FloorObjectViewModelFromJson(json);

  final int id;
  final String code;
  final String name;
  @JsonKey(unknownEnumValue: ApiResourceCategory.unknown)
  final ApiResourceCategory? category;
  final bool selectable;
  final int? capacity;
  final String? typeName;
  final double? pricePerHour;
  final String? zoneName;

  WorkspaceResourcePreview toEntity() => WorkspaceResourcePreview(
    id: id,
    code: code,
    name: name,
    category: mapResourceCategory(category),
    selectable: selectable,
    capacity: capacity,
    typeName: typeName,
    pricePerHour: pricePerHour,
    zoneName: zoneName,
  );
}

@JsonSerializable(createToJson: false)
class FloorViewModel {
  const FloorViewModel({
    required this.id,
    required this.name,
    this.resources = const [],
  });

  factory FloorViewModel.fromJson(Map<String, dynamic> json) =>
      _$FloorViewModelFromJson(json);

  final int id;
  final String name;
  final List<FloorObjectViewModel> resources;

  WorkspaceFloorSummary toEntity() => WorkspaceFloorSummary(
    id: id,
    name: name,
    resources: resources.map((e) => e.toEntity()).toList(),
  );
}
