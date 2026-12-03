import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:feature_booking/src/presentation/cubit/seats_selection_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/seats_selection_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements BookingRepository {}

void main() {
  late _MockRepo repository;
  late StreamController<AvailabilitySseEvent> sseController;

  const node = FloorResourceNode(
    id: 11,
    code: 'A-11',
    name: 'Desk A-11',
    category: SeatCategory.desk,
  );
  const floor = FloorPlanLayout(id: 1, name: 'Floor 1', resources: [node]);

  setUp(() {
    repository = _MockRepo();
    sseController = StreamController<AvailabilitySseEvent>.broadcast();
    when(
      () => repository.getFloorMaps(5),
    ).thenAnswer((_) async => const Ok([floor]));
    when(
      () => repository.streamAvailabilityEvents(5),
    ).thenAnswer((_) => sseController.stream);
    when(
      () => repository.getResourceDetail(workspaceId: 5, resourceId: 11),
    ).thenAnswer(
      (_) async => const Ok(
        PublicResourceDetail(
          id: 11,
          code: 'A-11',
          name: 'Desk A-11',
          category: SeatCategory.desk,
          pricePerHour: 45000,
        ),
      ),
    );
  });

  tearDown(() => sseController.close());

  blocTest<SeatsSelectionCubit, SeatsSelectionState>(
    'SSE update refreshes availability and auto-deselects booked seat',
    build: () {
      var callCount = 0;
      when(
        () => repository.getFloorAvailability(
          workspaceId: 5,
          startTime: '2026-12-04T09:00:00',
          endTime: '2026-12-04T12:00:00',
          floorId: 1,
        ),
      ).thenAnswer((_) async {
        callCount++;
        return Ok([
          ResourceAvailability(
            resourceId: 11,
            code: 'A-11',
            name: 'Desk A-11',
            category: SeatCategory.desk,
            state: callCount == 1
                ? AvailabilityStatus.available
                : AvailabilityStatus.booked,
          ),
        ]);
      });
      return SeatsSelectionCubit(repository);
    },
    act: (cubit) async {
      await cubit.initialize(
        workspaceId: 5,
        startTime: '2026-12-04T09:00:00',
        endTime: '2026-12-04T12:00:00',
      );
      await cubit.selectResource(node);
      expect(cubit.state.selectedResource?.id, 11);
      sseController.add(
        const AvailabilitySseEvent(
          workspaceId: 5,
          resourceId: 11,
          state: AvailabilityStatus.booked,
          eventType: 'RESOURCE_AVAILABILITY_CHANGED',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
    },
    verify: (cubit) {
      expect(cubit.state.selectedResource, isNull);
      expect(cubit.state.isSseConnected, isTrue);
    },
  );
}
