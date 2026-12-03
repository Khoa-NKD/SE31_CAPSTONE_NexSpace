// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_resource_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkspaceMediaModel _$WorkspaceMediaModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WorkspaceMediaModel', json, ($checkedConvert) {
      final val = WorkspaceMediaModel(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        workspaceId: $checkedConvert('workspaceId', (v) => (v as num).toInt()),
        url: $checkedConvert('url', (v) => v as String),
        mediaType: $checkedConvert('mediaType', (v) => v as String? ?? 'IMAGE'),
        cover: $checkedConvert('cover', (v) => v as bool? ?? false),
        isCover: $checkedConvert('isCover', (v) => v as bool?),
        displayOrder: $checkedConvert(
          'displayOrder',
          (v) => (v as num?)?.toInt() ?? 0,
        ),
      );
      return val;
    });

WorkspaceAmenityModel _$WorkspaceAmenityModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WorkspaceAmenityModel', json, ($checkedConvert) {
  final val = WorkspaceAmenityModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    workspaceId: $checkedConvert('workspaceId', (v) => (v as num).toInt()),
    amenityId: $checkedConvert('amenityId', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$ApiAmenityCategoryEnumMap,
        v,
        unknownValue: ApiAmenityCategory.unknown,
      ),
    ),
    icon: $checkedConvert('icon', (v) => v as String?),
    description: $checkedConvert('description', (v) => v as String?),
    addonPricePerHour: $checkedConvert(
      'addonPricePerHour',
      (v) => (v as num?)?.toDouble(),
    ),
    isComplimentary: $checkedConvert(
      'isComplimentary',
      (v) => v as bool? ?? true,
    ),
  );
  return val;
});

const _$ApiAmenityCategoryEnumMap = {
  ApiAmenityCategory.tech: 'TECH',
  ApiAmenityCategory.comfort: 'COMFORT',
  ApiAmenityCategory.space: 'SPACE',
  ApiAmenityCategory.unknown: 'unknown',
};

AmenityResponseModel _$AmenityResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AmenityResponseModel', json, ($checkedConvert) {
  final val = AmenityResponseModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    name: $checkedConvert('name', (v) => v as String),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$ApiAmenityCategoryEnumMap,
        v,
        unknownValue: ApiAmenityCategory.unknown,
      ),
    ),
    icon: $checkedConvert('icon', (v) => v as String?),
    description: $checkedConvert('description', (v) => v as String?),
    active: $checkedConvert('active', (v) => v as bool? ?? true),
  );
  return val;
});

FloorObjectViewModel _$FloorObjectViewModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FloorObjectViewModel', json, ($checkedConvert) {
  final val = FloorObjectViewModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    code: $checkedConvert('code', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$ApiResourceCategoryEnumMap,
        v,
        unknownValue: ApiResourceCategory.unknown,
      ),
    ),
    selectable: $checkedConvert('selectable', (v) => v as bool? ?? true),
    capacity: $checkedConvert('capacity', (v) => (v as num?)?.toInt()),
    typeName: $checkedConvert('typeName', (v) => v as String?),
    pricePerHour: $checkedConvert(
      'pricePerHour',
      (v) => (v as num?)?.toDouble(),
    ),
    zoneName: $checkedConvert('zoneName', (v) => v as String?),
  );
  return val;
});

const _$ApiResourceCategoryEnumMap = {
  ApiResourceCategory.desk: 'DESK',
  ApiResourceCategory.room: 'ROOM',
  ApiResourceCategory.unknown: 'unknown',
};

FloorViewModel _$FloorViewModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FloorViewModel', json, ($checkedConvert) {
      final val = FloorViewModel(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        name: $checkedConvert('name', (v) => v as String),
        resources: $checkedConvert(
          'resources',
          (v) =>
              (v as List<dynamic>?)
                  ?.map(
                    (e) => FloorObjectViewModel.fromJson(
                      e as Map<String, dynamic>,
                    ),
                  )
                  .toList() ??
              const [],
        ),
      );
      return val;
    });
