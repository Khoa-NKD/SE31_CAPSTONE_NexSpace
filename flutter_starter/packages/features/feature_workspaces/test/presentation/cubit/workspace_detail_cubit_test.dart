import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_detail_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/workspace_detail_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements WorkspacesRepository {}

class _FakeSessionReader implements SessionReader {
  @override
  Stream<SessionSnapshot> get changes => const Stream.empty();

  @override
  SessionSnapshot get current => const SessionSnapshot(userId: '1');

  @override
  bool get isAuthenticated => true;

  @override
  String? get role => 'USER';

  @override
  String? get userId => '1';
}

void main() {
  late _MockRepo repository;

  setUp(() {
    repository = _MockRepo();
    when(() => repository.getWorkspaceDetail(5)).thenAnswer(
      (_) async => const Ok(
        WorkspaceDetail(
          id: 5,
          name: 'NexSpace Marina',
          operatingHours: [
            WorkspaceOperatingHour(
              dayOfWeek: 5,
              openTime: '08:00',
              closeTime: '18:00',
            ),
          ],
        ),
      ),
    );
    when(
      () => repository.getWorkspaceMedia(5),
    ).thenAnswer((_) async => const Ok([]));
    when(
      () => repository.getWorkspaceAmenities(5),
    ).thenAnswer((_) async => const Ok([]));
    when(
      () => repository.getWorkspaceOperatingHours(5),
    ).thenAnswer((_) async => const Ok([]));
    when(
      () => repository.getWorkspaceFloorMaps(5),
    ).thenAnswer((_) async => const Ok([]));
    when(() => repository.getWorkspaceReviews(5)).thenAnswer(
      (_) async => const Ok(
        WorkspaceReviewsSummary(
          averageRating: 4.8,
          totalReviews: 1,
          reviews: [
            WorkspaceReviewItem(
              id: 77,
              authorName: 'An',
              rating: 5,
              helpfulCount: 2,
            ),
          ],
        ),
      ),
    );
  });

  blocTest<WorkspaceDetailCubit, WorkspaceDetailState>(
    'load fetches detail + reviews and validates time slot against hours',
    build: () => WorkspaceDetailCubit(repository, _FakeSessionReader()),
    act: (cubit) async {
      await cubit.load(5);
      cubit.selectTimeRange(
        DateTime(2026, 12, 4, 20, 0),
        DateTime(2026, 12, 4, 22, 0),
      );
    },
    verify: (cubit) {
      expect(cubit.state.detail?.name, 'NexSpace Marina');
      expect(
        cubit.state.slotValidationError,
        'Khung giờ đã chọn nằm ngoài giờ hoạt động của không gian',
      );
    },
  );
}
