import 'package:feature_booking/src/data/models/booking_enums.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:json_annotation/json_annotation.dart';

part 'floor_map_models.g.dart';

@JsonSerializable(createToJson: false)
class FloorDecorationItemModel {
  const FloorDecorationItemModel({
    required this.id,
    this.kind = 'OTHER',
    required this.label,
    required this.posX,
    required this.posY,
    required this.width,
    required this.height,
    this.rotation = 0,
    this.color = '#CBD5E1',
    this.icon,
  });

  factory FloorDecorationItemModel.fromJson(Map<String, dynamic> json) =>
      _$FloorDecorationItemModelFromJson(json);

  final String id;
  final String kind;
  final String label;
  final double posX;
  final double posY;
  final double width;
  final double height;
  final double rotation;
  final String color;
  final String? icon;

  FloorDecorationItem toEntity() => FloorDecorationItem(
    id: id,
    kind: kind,
    label: label,
    posX: posX,
    posY: posY,
    width: width,
    height: height,
    rotation: rotation,
    color: color,
    icon: icon,
  );
}

@JsonSerializable(createToJson: false)
class FloorObjectModel {
  const FloorObjectModel({
    required this.id,
    required this.code,
    required this.name,
    this.category,
    this.posX = 0,
    this.posY = 0,
    this.width = 60,
    this.height = 60,
    this.rotation = 0,
    this.selectable = true,
    this.capacity,
    this.typeName,
    this.pricePerHour,
    this.zoneName,
    this.state,
  });

  factory FloorObjectModel.fromJson(Map<String, dynamic> json) =>
      _$FloorObjectModelFromJson(json);

  final int id;
  final String code;
  final String name;
  @JsonKey(unknownEnumValue: ApiSeatCategory.unknown)
  final ApiSeatCategory? category;
  final double posX;
  final double posY;
  final double width;
  final double height;
  final double rotation;
  final bool selectable;
  final int? capacity;
  final String? typeName;
  final double? pricePerHour;
  final String? zoneName;
  @JsonKey(unknownEnumValue: ApiAvailabilityState.unknown)
  final ApiAvailabilityState? state;

  FloorResourceNode toEntity() => FloorResourceNode(
    id: id,
    code: code,
    name: name,
    category: mapSeatCategory(category),
    posX: posX,
    posY: posY,
    width: width,
    height: height,
    rotation: rotation,
    selectable: selectable,
    capacity: capacity,
    typeName: typeName,
    pricePerHour: pricePerHour,
    zoneName: zoneName,
    state: mapAvailabilityState(state),
  );
}

@JsonSerializable(createToJson: false)
class FloorPlanViewModel {
  const FloorPlanViewModel({
    required this.id,
    required this.name,
    this.width = 800,
    this.height = 600,
    this.pixelsPerMetre,
    this.resources = const [],
    this.decorations = const [],
  });

  factory FloorPlanViewModel.fromJson(Map<String, dynamic> json) =>
      _$FloorPlanViewModelFromJson(json);

  final int id;
  final String name;
  final double width;
  final double height;
  final double? pixelsPerMetre;
  final List<FloorObjectModel> resources;
  final List<FloorDecorationItemModel> decorations;

  FloorPlanLayout toEntity() => FloorPlanLayout(
    id: id,
    name: name,
    width: width,
    height: height,
    pixelsPerMetre: pixelsPerMetre,
    resources: resources.map((e) => e.toEntity()).toList(),
    decorations: decorations.map((e) => e.toEntity()).toList(),
  );
}

@JsonSerializable(createToJson: false)
class ResourceAvailabilityModel {
  const ResourceAvailabilityModel({
    required this.resourceId,
    required this.code,
    required this.name,
    this.category,
    this.capacity,
    this.resourceTypeName,
    this.zoneName,
    this.pricePerHour,
    this.selectable = true,
    this.state,
    this.isOccupiedByMe = false,
  });

  factory ResourceAvailabilityModel.fromJson(Map<String, dynamic> json) =>
      _$ResourceAvailabilityModelFromJson(json);

  final int resourceId;
  final String code;
  final String name;
  @JsonKey(unknownEnumValue: ApiSeatCategory.unknown)
  final ApiSeatCategory? category;
  final int? capacity;
  final String? resourceTypeName;
  final String? zoneName;
  final double? pricePerHour;
  final bool selectable;
  @JsonKey(unknownEnumValue: ApiAvailabilityState.unknown)
  final ApiAvailabilityState? state;
  final bool? isOccupiedByMe;

  ResourceAvailability toEntity() => ResourceAvailability(
    resourceId: resourceId,
    code: code,
    name: name,
    category: mapSeatCategory(category),
    capacity: capacity,
    resourceTypeName: resourceTypeName,
    zoneName: zoneName,
    pricePerHour: pricePerHour,
    selectable: selectable,
    state: mapAvailabilityState(state),
    isOccupiedByMe: isOccupiedByMe ?? false,
  );
}

@JsonSerializable(createToJson: false)
class PublicResourceDetailModel {
  const PublicResourceDetailModel({
    required this.id,
    required this.code,
    required this.name,
    this.category,
    this.capacity,
    this.pricePerHour,
    this.zoneName,
    this.noiseLevel,
    this.typeName,
    this.typeDescription,
    this.photos = const [],
    this.floorPlanId,
    this.floorName,
    this.floorNumber,
  });

  factory PublicResourceDetailModel.fromJson(Map<String, dynamic> json) =>
      _$PublicResourceDetailModelFromJson(json);

  final int id;
  final String code;
  final String name;
  @JsonKey(unknownEnumValue: ApiSeatCategory.unknown)
  final ApiSeatCategory? category;
  final int? capacity;
  final double? pricePerHour;
  final String? zoneName;
  final String? noiseLevel;
  final String? typeName;
  final String? typeDescription;
  final List<String> photos;
  final int? floorPlanId;
  final String? floorName;
  final int? floorNumber;

  PublicResourceDetail toEntity() => PublicResourceDetail(
    id: id,
    code: code,
    name: name,
    category: mapSeatCategory(category),
    capacity: capacity,
    pricePerHour: pricePerHour,
    zoneName: zoneName,
    noiseLevel: noiseLevel,
    typeName: typeName,
    typeDescription: typeDescription,
    photos: photos,
    floorPlanId: floorPlanId,
    floorName: floorName,
    floorNumber: floorNumber,
  );
}
