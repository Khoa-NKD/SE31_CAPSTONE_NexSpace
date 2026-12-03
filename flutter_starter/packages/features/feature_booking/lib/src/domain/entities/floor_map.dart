import 'package:freezed_annotation/freezed_annotation.dart';

part 'floor_map.freezed.dart';

enum AvailabilityStatus {
  available,
  locked,
  holding,
  booked,
  disabled,
  maintenance,
}

enum SeatCategory { desk, room }

@freezed
abstract class FloorDecorationItem with _$FloorDecorationItem {
  const factory FloorDecorationItem({
    required String id,
    @Default('OTHER') String kind,
    required String label,
    required double posX,
    required double posY,
    required double width,
    required double height,
    @Default(0) double rotation,
    @Default('#CBD5E1') String color,
    String? icon,
  }) = _FloorDecorationItem;
}

@freezed
abstract class FloorResourceNode with _$FloorResourceNode {
  const factory FloorResourceNode({
    required int id,
    required String code,
    required String name,
    required SeatCategory category,
    @Default(0) double posX,
    @Default(0) double posY,
    @Default(60) double width,
    @Default(60) double height,
    @Default(0) double rotation,
    @Default(true) bool selectable,
    int? capacity,
    String? typeName,
    double? pricePerHour,
    String? zoneName,
    @Default(AvailabilityStatus.available) AvailabilityStatus state,
  }) = _FloorResourceNode;
}

@freezed
abstract class FloorPlanLayout with _$FloorPlanLayout {
  const factory FloorPlanLayout({
    required int id,
    required String name,
    @Default(800) double width,
    @Default(600) double height,
    double? pixelsPerMetre,
    @Default(<FloorResourceNode>[]) List<FloorResourceNode> resources,
    @Default(<FloorDecorationItem>[]) List<FloorDecorationItem> decorations,
  }) = _FloorPlanLayout;
}

@freezed
abstract class ResourceAvailability with _$ResourceAvailability {
  const factory ResourceAvailability({
    required int resourceId,
    required String code,
    required String name,
    required SeatCategory category,
    int? capacity,
    String? resourceTypeName,
    String? zoneName,
    double? pricePerHour,
    @Default(true) bool selectable,
    @Default(AvailabilityStatus.available) AvailabilityStatus state,
    @Default(false) bool isOccupiedByMe,
  }) = _ResourceAvailability;
}

@freezed
abstract class PublicResourceDetail with _$PublicResourceDetail {
  const factory PublicResourceDetail({
    required int id,
    required String code,
    required String name,
    required SeatCategory category,
    int? capacity,
    double? pricePerHour,
    String? zoneName,
    String? noiseLevel,
    String? typeName,
    String? typeDescription,
    @Default(<String>[]) List<String> photos,
    int? floorPlanId,
    String? floorName,
    int? floorNumber,
  }) = _PublicResourceDetail;
}

@freezed
abstract class AvailabilitySseEvent with _$AvailabilitySseEvent {
  const factory AvailabilitySseEvent({
    int? workspaceId,
    int? resourceId,
    AvailabilityStatus? state,
    String? eventType,
  }) = _AvailabilitySseEvent;
}
