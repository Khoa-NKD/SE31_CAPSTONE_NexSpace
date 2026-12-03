import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

/// Hợp đồng mỗi feature module phải cài đặt. App chỉ biết tới interface này.
abstract interface class FeatureModule {
  /// Đăng ký API, repository, cubit của module.
  void registerDependencies(GetIt getIt);

  /// Các route module sở hữu (path lấy từ AppRoutes).
  List<RouteBase> get routes;
}
