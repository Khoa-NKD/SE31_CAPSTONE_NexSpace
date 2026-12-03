// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'floor_map_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FloorDecorationItemModel _$FloorDecorationItemModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FloorDecorationItemModel', json, ($checkedConvert) {
  final val = FloorDecorationItemModel(
    id: $checkedConvert('id', (v) => v as String),
    kind: $checkedConvert('kind', (v) => v as String? ?? 'OTHER'),
    label: $checkedConvert('label', (v) => v as String),
    posX: $checkedConvert('posX', (v) => (v as num).toDouble()),
    posY: $checkedConvert('posY', (v) => (v as num).toDouble()),
    width: $checkedConvert('width', (v) => (v as num).toDouble()),
    height: $checkedConvert('height', (v) => (v as num).toDouble()),
    rotation: $checkedConvert('rotation', (v) => (v as num?)?.toDouble() ?? 0),
    color: $checkedConvert('color', (v) => v as String? ?? '#CBD5E1'),
    icon: $checkedConvert('icon', (v) => v as String?),
  );
  return val;
});

FloorObjectModel _$FloorObjectModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FloorObjectModel', json, ($checkedConvert) {
      final val = FloorObjectModel(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        code: $checkedConvert('code', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        category: $checkedConvert(
          'category',
          (v) => $enumDecodeNullable(
            _$ApiSeatCategoryEnumMap,
            v,
            unknownValue: ApiSeatCategory.unknown,
          ),
        ),
        posX: $checkedConvert('posX', (v) => (v as num?)?.toDouble() ?? 0),
        posY: $checkedConvert('posY', (v) => (v as num?)?.toDouble() ?? 0),
        width: $checkedConvert('width', (v) => (v as num?)?.toDouble() ?? 60),
        height: $checkedConvert('height', (v) => (v as num?)?.toDouble() ?? 60),
        rotation: $checkedConvert(
          'rotation',
          (v) => (v as num?)?.toDouble() ?? 0,
        ),
        selectable: $checkedConvert('selectable', (v) => v as bool? ?? true),
        capacity: $checkedConvert('capacity', (v) => (v as num?)?.toInt()),
        typeName: $checkedConvert('typeName', (v) => v as String?),
        pricePerHour: $checkedConvert(
          'pricePerHour',
          (v) => (v as num?)?.toDouble(),
        ),
        zoneName: $checkedConvert('zoneName', (v) => v as String?),
        state: $checkedConvert(
          'state',
          (v) => $enumDecodeNullable(
            _$ApiAvailabilityStateEnumMap,
            v,
            unknownValue: ApiAvailabilityState.unknown,
          ),
        ),
      );
      return val;
    });

const _$ApiSeatCategoryEnumMap = {
  ApiSeatCategory.desk: 'DESK',
  ApiSeatCategory.room: 'ROOM',
  ApiSeatCategory.unknown: 'unknown',
};

const _$ApiAvailabilityStateEnumMap = {
  ApiAvailabilityState.available: 'AVAILABLE',
  ApiAvailabilityState.locked: 'LOCKED',
  ApiAvailabilityState.holding: 'HOLDING',
  ApiAvailabilityState.booked: 'BOOKED',
  ApiAvailabilityState.disabled: 'DISABLED',
  ApiAvailabilityState.maintenance: 'MAINTENANCE',
  ApiAvailabilityState.unknown: 'unknown',
};

FloorPlanViewModel _$FloorPlanViewModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FloorPlanViewModel', json, ($checkedConvert) {
  final val = FloorPlanViewModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    width: $checkedConvert('width', (v) => (v as num?)?.toDouble() ?? 800),
    height: $checkedConvert('height', (v) => (v as num?)?.toDouble() ?? 600),
    pixelsPerMetre: $checkedConvert(
      'pixelsPerMetre',
      (v) => (v as num?)?.toDouble(),
    ),
    resources: $checkedConvert(
      'resources',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => FloorObjectModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
    decorations: $checkedConvert(
      'decorations',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => FloorDecorationItemModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
    ),
  );
  return val;
});

ResourceAvailabilityModel _$ResourceAvailabilityModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ResourceAvailabilityModel', json, ($checkedConvert) {
  final val = ResourceAvailabilityModel(
    resourceId: $checkedConvert('resourceId', (v) => (v as num).toInt()),
    code: $checkedConvert('code', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$ApiSeatCategoryEnumMap,
        v,
        unknownValue: ApiSeatCategory.unknown,
      ),
    ),
    capacity: $checkedConvert('capacity', (v) => (v as num?)?.toInt()),
    resourceTypeName: $checkedConvert('resourceTypeName', (v) => v as String?),
    zoneName: $checkedConvert('zoneName', (v) => v as String?),
    pricePerHour: $checkedConvert(
      'pricePerHour',
      (v) => (v as num?)?.toDouble(),
    ),
    selectable: $checkedConvert('selectable', (v) => v as bool? ?? true),
    state: $checkedConvert(
      'state',
      (v) => $enumDecodeNullable(
        _$ApiAvailabilityStateEnumMap,
        v,
        unknownValue: ApiAvailabilityState.unknown,
      ),
    ),
    isOccupiedByMe: $checkedConvert(
      'isOccupiedByMe',
      (v) => v as bool? ?? false,
    ),
  );
  return val;
});

PublicResourceDetailModel _$PublicResourceDetailModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PublicResourceDetailModel', json, ($checkedConvert) {
  final val = PublicResourceDetailModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    code: $checkedConvert('code', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$ApiSeatCategoryEnumMap,
        v,
        unknownValue: ApiSeatCategory.unknown,
      ),
    ),
    capacity: $checkedConvert('capacity', (v) => (v as num?)?.toInt()),
    pricePerHour: $checkedConvert(
      'pricePerHour',
      (v) => (v as num?)?.toDouble(),
    ),
    zoneName: $checkedConvert('zoneName', (v) => v as String?),
    noiseLevel: $checkedConvert('noiseLevel', (v) => v as String?),
    typeName: $checkedConvert('typeName', (v) => v as String?),
    typeDescription: $checkedConvert('typeDescription', (v) => v as String?),
    photos: $checkedConvert(
      'photos',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    floorPlanId: $checkedConvert('floorPlanId', (v) => (v as num?)?.toInt()),
    floorName: $checkedConvert('floorName', (v) => v as String?),
    floorNumber: $checkedConvert('floorNumber', (v) => (v as num?)?.toInt()),
  );
  return val;
});
