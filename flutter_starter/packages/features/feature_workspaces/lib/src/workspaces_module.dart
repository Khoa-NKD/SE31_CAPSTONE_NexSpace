import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:dio/dio.dart';
import 'package:feature_workspaces/src/data/local/device_location_service_impl.dart';
import 'package:feature_workspaces/src/data/models/workspace_enums.dart';
import 'package:feature_workspaces/src/data/remote/customer_personalization_api.dart';
import 'package:feature_workspaces/src/data/remote/public_workspaces_api.dart';
import 'package:feature_workspaces/src/data/repositories/workspaces_repository_impl.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/domain/services/device_location_service.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorites_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/landing_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/saved_searches_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_detail_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_search_cubit.dart';
import 'package:feature_workspaces/src/presentation/pages/favorites_page.dart';
import 'package:feature_workspaces/src/presentation/pages/landing_page.dart';
import 'package:feature_workspaces/src/presentation/pages/saved_searches_page.dart';
import 'package:feature_workspaces/src/presentation/pages/workspace_detail_page.dart';
import 'package:feature_workspaces/src/presentation/pages/workspace_search_page.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class WorkspacesModule implements FeatureModule {
  const WorkspacesModule();

  @override
  void registerDependencies(GetIt getIt) {
    getIt
      ..registerLazySingleton<DeviceLocationService>(
        DeviceLocationServiceImpl.new,
      )
      ..registerLazySingleton(() => PublicWorkspacesApi(getIt<Dio>()))
      ..registerLazySingleton(() => CustomerPersonalizationApi(getIt<Dio>()))
      ..registerLazySingleton<WorkspacesRepository>(
        () => WorkspacesRepositoryImpl(
          getIt<PublicWorkspacesApi>(),
          getIt<CustomerPersonalizationApi>(),
          getIt<SessionReader>(),
        ),
      )
      ..registerLazySingleton(
        () => FavoriteIdsCubit(
          getIt<WorkspacesRepository>(),
          getIt<SessionReader>(),
        ),
      )
      ..registerFactory(
        () => LandingCubit(
          getIt<WorkspacesRepository>(),
          getIt<DeviceLocationService>(),
          getIt<SessionReader>(),
        ),
      )
      ..registerFactory(
        () => WorkspaceSearchCubit(
          getIt<WorkspacesRepository>(),
          getIt<DeviceLocationService>(),
        ),
      )
      ..registerFactory(
        () => WorkspaceDetailCubit(
          getIt<WorkspacesRepository>(),
          getIt<SessionReader>(),
        ),
      )
      ..registerFactory(() => FavoritesCubit(getIt<WorkspacesRepository>()))
      ..registerFactory(
        () => SavedSearchesCubit(getIt<WorkspacesRepository>()),
      );
  }

  @override
  List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const LandingPage(),
    ),
    GoRoute(
      path: AppRoutes.workspaces,
      builder: (context, state) {
        final params = state.uri.queryParameters;
        return WorkspaceSearchPage(
          initialFilter: WorkspaceSearchFilter(
            search: params['search'],
            category: _parseCategory(params['category']),
            city: params['city'],
            district: params['district'],
            nearbyOnly: params['nearby'] == 'true',
            lat: double.tryParse(params['lat'] ?? ''),
            lng: double.tryParse(params['lng'] ?? ''),
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.workspaceDetail,
      builder: (context, state) {
        final raw = state.pathParameters['id'] ?? '0';
        final cleaned = raw.toUpperCase().startsWith('WS-')
            ? raw.substring(3)
            : raw;
        return WorkspaceDetailPage(workspaceId: int.tryParse(cleaned) ?? 0);
      },
    ),
    GoRoute(
      path: AppRoutes.favorites,
      builder: (context, state) => const FavoritesPage(),
    ),
    GoRoute(
      path: AppRoutes.savedSearches,
      builder: (context, state) => const SavedSearchesPage(),
    ),
  ];

  WorkspaceCategory? _parseCategory(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    for (final val in WorkspaceCategory.values) {
      if (workspaceCategoryToQuery(val).toUpperCase() == raw.toUpperCase()) {
        return val;
      }
    }
    return null;
  }
}
