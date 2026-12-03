import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/services/device_location_service.dart';
import 'package:flutter/services.dart';

class DeviceLocationServiceImpl implements DeviceLocationService {
  const DeviceLocationServiceImpl();

  static const _channel = MethodChannel('nexspace/location');

  @override
  Future<GeoPoint?> getCurrentLocation() async {
    try {
      final result = await _channel
          .invokeMethod<Map<Object?, Object?>>('getCurrentLocation')
          .timeout(const Duration(seconds: 6));
      if (result == null) return null;
      final lat = result['lat'];
      final lng = result['lng'];
      if (lat is num && lng is num) {
        return GeoPoint(lat: lat.toDouble(), lng: lng.toDouble());
      }
      return null;
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    } catch (_) {
      return null;
    }
  }
}
