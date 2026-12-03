import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';

class CityPresetHub {
  const CityPresetHub({
    required this.label,
    required this.city,
    required this.point,
  });

  final String label;
  final String city;
  final GeoPoint point;
}

const List<CityPresetHub> defaultCityHubs = [
  CityPresetHub(
    label: 'Đà Nẵng (Hải Châu)',
    city: 'Đà Nẵng',
    point: GeoPoint(lat: 16.0544, lng: 108.2022),
  ),
  CityPresetHub(
    label: 'TP. Hồ Chí Minh (Quận 1)',
    city: 'TP. Hồ Chí Minh',
    point: GeoPoint(lat: 10.7769, lng: 106.7009),
  ),
  CityPresetHub(
    label: 'Hà Nội (Hoàn Kiếm)',
    city: 'Hà Nội',
    point: GeoPoint(lat: 21.0285, lng: 105.8542),
  ),
];

abstract interface class DeviceLocationService {
  Future<GeoPoint?> getCurrentLocation();
}
