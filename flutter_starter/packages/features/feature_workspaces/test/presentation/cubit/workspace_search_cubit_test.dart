import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/domain/services/device_location_service.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_search_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_search_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements WorkspacesRepository {}

class _MockLocation extends Mock implements DeviceLocationService {}

void main() {
  late _MockRepo repository;
  late _MockLocation locationService;

  setUpAll(() {
    registerFallbackValue(const WorkspaceSearchFilter());
    registerFallbackValue(const SavedSearchCriteria());
  });

  setUp(() {
    repository = _MockRepo();
    locationService = _MockLocation();
    when(
      () => repository.getAmenityCatalog(),
    ).thenAnswer((_) async => const Ok([]));
  });

  blocTest<WorkspaceSearchCubit, WorkspaceSearchState>(
    'initialize executes public workspace search',
    build: () {
      when(() => repository.searchWorkspaces(any())).thenAnswer(
        (_) async => const Ok(
          WorkspacePage(
            items: [WorkspaceSummary(id: 5, name: 'Marina Hub')],
            totalElements: 1,
          ),
        ),
      );
      return WorkspaceSearchCubit(repository, locationService);
    },
    act: (cubit) => cubit.initialize(const WorkspaceSearchFilter()),
    verify: (cubit) {
      expect(cubit.state.items.single.id, 5);
      expect(cubit.state.isLoading, isFalse);
    },
  );

  blocTest<WorkspaceSearchCubit, WorkspaceSearchState>(
    'enableNearbyFromGps queries nearby endpoint when GPS resolves',
    build: () {
      when(
        () => locationService.getCurrentLocation(),
      ).thenAnswer((_) async => const GeoPoint(lat: 16.0544, lng: 108.2022));
      when(
        () => repository.getNearbyWorkspaces(
          lat: 16.0544,
          lng: 108.2022,
          radiusKm: 10.0,
          page: 1,
          size: 12,
        ),
      ).thenAnswer(
        (_) async => const Ok(
          WorkspacePage(
            items: [
              WorkspaceSummary(id: 8, name: 'Nearby Hub', distanceKm: 1.4),
            ],
            totalElements: 1,
          ),
        ),
      );
      return WorkspaceSearchCubit(repository, locationService);
    },
    act: (cubit) => cubit.enableNearbyFromGps(),
    verify: (cubit) {
      expect(cubit.state.filter.nearbyOnly, isTrue);
      expect(cubit.state.items.single.distanceKm, 1.4);
    },
  );

  blocTest<WorkspaceSearchCubit, WorkspaceSearchState>(
    'enableNearbyFromGps emits guidance infoMessage when GPS returns null',
    build: () {
      when(
        () => locationService.getCurrentLocation(),
      ).thenAnswer((_) async => null);
      return WorkspaceSearchCubit(repository, locationService);
    },
    act: (cubit) => cubit.enableNearbyFromGps(),
    verify: (cubit) {
      expect(cubit.state.infoMessage, isNotNull);
      expect(cubit.state.filter.nearbyOnly, isFalse);
    },
  );
}
