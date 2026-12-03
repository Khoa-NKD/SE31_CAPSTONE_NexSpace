import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:feature_booking/src/presentation/cubit/booking_review_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/booking_review_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements BookingRepository {}

void main() {
  late _MockRepo repository;

  setUpAll(() {
    registerFallbackValue(PriceType.hourly);
  });

  setUp(() {
    repository = _MockRepo();
    when(() => repository.getWorkspaceAddons(1)).thenAnswer(
      (_) async => const Ok([
        BookingAddonOption(
          amenityId: 7,
          name: 'Màn hình rời 27"',
          isComplimentary: false,
          addonPricePerHour: 20000,
        ),
      ]),
    );
  });

  blocTest<BookingReviewCubit, BookingReviewState>(
    'initialize acquires hold, calculates price, and updates addons on toggle',
    build: () {
      when(
        () => repository.calculatePrice(
          workspaceId: 1,
          resourceId: 11,
          startTime: '2026-12-04T09:00:00',
          endTime: '2026-12-04T11:00:00',
          priceType: PriceType.hourly,
          amenityIds: any(named: 'amenityIds'),
        ),
      ).thenAnswer((inv) async {
        final ids = inv.namedArguments[#amenityIds] as List<int>;
        return Ok(
          PriceCalculation(
            resourceId: 11,
            resourceName: 'Desk A-11',
            resourceCode: 'A-11',
            baseAmount: 90000,
            addonAmount: ids.contains(7) ? 40000 : 0,
            finalPrice: ids.contains(7) ? 130000 : 90000,
          ),
        );
      });
      when(
        () => repository.holdResource(
          resourceId: 11,
          startTime: '2026-12-04T09:00:00',
          endTime: '2026-12-04T11:00:00',
          partySize: 1,
          priceType: PriceType.hourly,
          amenityIds: const [],
          notes: null,
          turnstileToken: null,
        ),
      ).thenAnswer(
        (_) async => const Ok(
          HoldResourceResult(
            bookingId: 900,
            bookingCode: 'BK-900',
            ttlSeconds: 600,
            remainingHoldAttempts: 2,
          ),
        ),
      );
      when(
        () => repository.updateBookingAddons(bookingId: 900, amenityIds: [7]),
      ).thenAnswer(
        (_) async => const Ok(
          BookingRecord(
            id: 900,
            bookingCode: 'BK-900',
            status: BookingStatus.pendingPayment,
            finalPrice: 130000,
          ),
        ),
      );
      return BookingReviewCubit(repository);
    },
    act: (cubit) async {
      await cubit.initialize(
        workspaceId: 1,
        resourceId: 11,
        startTime: '2026-12-04T09:00:00',
        endTime: '2026-12-04T11:00:00',
      );
      await cubit.toggleAddon(7);
    },
    verify: (cubit) {
      expect(cubit.state.activeHold?.bookingId, 900);
      expect(cubit.state.remainingSeconds, greaterThan(590));
      expect(cubit.state.priceCalculation?.finalPrice, 130000);
    },
  );
}
