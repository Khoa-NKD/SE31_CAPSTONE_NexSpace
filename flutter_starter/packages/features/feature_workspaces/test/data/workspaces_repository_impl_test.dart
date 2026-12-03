import 'package:core/core.dart';
import 'package:feature_workspaces/src/data/models/personalization_models.dart';
import 'package:feature_workspaces/src/data/models/workspace_dto_models.dart';
import 'package:feature_workspaces/src/data/remote/customer_personalization_api.dart';
import 'package:feature_workspaces/src/data/remote/public_workspaces_api.dart';
import 'package:feature_workspaces/src/data/repositories/workspaces_repository_impl.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockPublicApi extends Mock implements PublicWorkspacesApi {}

class _MockPersonalApi extends Mock implements CustomerPersonalizationApi {}

class _FakeSessionReader implements SessionReader {
  _FakeSessionReader(this.authenticated);

  final bool authenticated;

  @override
  Stream<SessionSnapshot> get changes => const Stream.empty();

  @override
  SessionSnapshot get current => authenticated
      ? const SessionSnapshot(userId: '1')
      : const SessionSnapshot();

  @override
  bool get isAuthenticated => authenticated;

  @override
  String? get role => authenticated ? 'USER' : null;

  @override
  String? get userId => authenticated ? '1' : null;
}

void main() {
  late _MockPublicApi publicApi;
  late _MockPersonalApi personalApi;

  setUpAll(() {
    registerFallbackValue(
      const CreateSavedSearchRequestModel(
        name: '',
        criteria: SavedSearchCriteriaModel(),
      ),
    );
  });

  setUp(() {
    publicApi = _MockPublicApi();
    personalApi = _MockPersonalApi();
  });

  test(
    'searchWorkspaces sends comma-separated amenityIds and resourceCategories',
    () async {
      final repo = WorkspacesRepositoryImpl(
        publicApi,
        personalApi,
        _FakeSessionReader(false),
      );
      Map<String, dynamic>? capturedQueries;
      when(() => publicApi.searchWorkspaces(any())).thenAnswer((inv) async {
        capturedQueries = inv.positionalArguments.first as Map<String, dynamic>;
        return const ApiResponse(
          data: PagedResponse(
            listObjects: [
              WorkspaceDtoModel(
                id: 101,
                name: 'Central Hub',
                pricePerHour: 50000,
              ),
            ],
            pageNumber: 1,
            pageSize: 12,
            totalRecords: 1,
            totalPages: 1,
          ),
        );
      });

      final result = await repo.searchWorkspaces(
        const WorkspaceSearchFilter(
          search: 'Hải Châu',
          amenityIds: [1, 3],
          resourceCategories: [
            ResourceCategoryType.desk,
            ResourceCategoryType.room,
          ],
        ),
      );

      expect(capturedQueries?['amenityIds'], '1,3');
      expect(capturedQueries?['resourceCategories'], 'DESK,ROOM');
      expect(
        result,
        isA<Ok<WorkspacePage>>().having(
          (r) => r.value.items.single.id,
          'id',
          101,
        ),
      );
    },
  );

  test(
    'getMyFavoriteIds returns empty set for guest without calling API',
    () async {
      final repo = WorkspacesRepositoryImpl(
        publicApi,
        personalApi,
        _FakeSessionReader(false),
      );

      final result = await repo.getMyFavoriteIds();

      expect(result, const Ok(<int>{}));
      verifyNever(() => personalApi.getMyFavoriteIds());
    },
  );

  test('authenticated user can save search filter', () async {
    final repo = WorkspacesRepositoryImpl(
      publicApi,
      personalApi,
      _FakeSessionReader(true),
    );
    when(() => personalApi.createSavedSearch(any())).thenAnswer(
      (_) async => const ApiResponse(
        data: SavedSearchFilterModel(
          id: 9,
          name: 'Hải Châu yên tĩnh',
          criteria: SavedSearchCriteriaModel(district: 'Hải Châu'),
        ),
      ),
    );

    final result = await repo.createSavedSearch(
      name: 'Hải Châu yên tĩnh',
      criteria: const SavedSearchCriteria(district: 'Hải Châu'),
    );

    expect(
      result,
      isA<Ok<SavedSearchFilter>>().having((r) => r.value.id, 'id', 9),
    );
  });
}
