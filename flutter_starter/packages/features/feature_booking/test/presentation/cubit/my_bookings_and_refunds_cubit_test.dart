import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:feature_booking/src/presentation/cubit/my_bookings_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/my_bookings_state.dart';
import 'package:feature_booking/src/presentation/cubit/my_refunds_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/my_refunds_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements BookingRepository {}

void main() {
  late _MockRepo repository;

  setUp(() => repository = _MockRepo());

  blocTest<MyBookingsCubit, MyBookingsState>(
    'cancelBooking updates matching item status in MyBookings list',
    build: () {
      when(
        () => repository.getMyBookings(status: null, page: 1, size: 12),
      ).thenAnswer(
        (_) async => const Ok(
          BookingPage(
            items: [
              BookingRecord(
                id: 55,
                bookingCode: 'BK-55',
                status: BookingStatus.confirmed,
                finalPrice: 100000,
              ),
            ],
            totalElements: 1,
          ),
        ),
      );
      when(
        () => repository.cancelBooking(bookingId: 55, reason: 'Bận đột xuất'),
      ).thenAnswer(
        (_) async => const Ok(
          BookingRecord(
            id: 55,
            bookingCode: 'BK-55',
            status: BookingStatus.cancelled,
            finalPrice: 100000,
          ),
        ),
      );
      return MyBookingsCubit(repository);
    },
    act: (cubit) async {
      await cubit.load();
      await cubit.cancelBooking(bookingId: 55, reason: 'Bận đột xuất');
    },
    verify: (cubit) {
      expect(cubit.state.items.single.status, BookingStatus.cancelled);
    },
  );

  blocTest<MyRefundsCubit, MyRefundsState>(
    'MyRefundsCubit loads refunds and updates bank info',
    build: () {
      when(() => repository.getBankCatalog()).thenAnswer(
        (_) async => const Ok([BankOption(name: 'Vietcombank', bin: '970436')]),
      );
      when(() => repository.getMyRefunds(status: null, size: 30)).thenAnswer(
        (_) async => const Ok(
          RefundPage(
            items: [
              RefundRequestRecord(
                id: 8,
                bookingId: 55,
                bookingCode: 'BK-55',
                status: RefundStatus.pending,
                needsBankInfo: true,
                requestedAmount: 80000,
              ),
            ],
          ),
        ),
      );
      when(
        () => repository.updateRefundBankInfo(
          refundId: 8,
          bankName: 'Vietcombank',
          bankBin: '970436',
          bankAccountNumber: '00112233',
          bankAccountName: 'NGUYEN VAN A',
        ),
      ).thenAnswer(
        (_) async => const Ok(
          RefundRequestRecord(
            id: 8,
            bookingId: 55,
            bookingCode: 'BK-55',
            status: RefundStatus.pending,
            needsBankInfo: false,
            requestedAmount: 80000,
          ),
        ),
      );
      return MyRefundsCubit(repository);
    },
    act: (cubit) async {
      await cubit.load();
      await cubit.updateBankInfo(
        refundId: 8,
        bankName: 'Vietcombank',
        bankBin: '970436',
        bankAccountNumber: '00112233',
        bankAccountName: 'NGUYEN VAN A',
      );
    },
    verify: (cubit) {
      expect(cubit.state.items.single.needsBankInfo, isFalse);
      expect(cubit.state.banks.single.bin, '970436');
    },
  );
}
