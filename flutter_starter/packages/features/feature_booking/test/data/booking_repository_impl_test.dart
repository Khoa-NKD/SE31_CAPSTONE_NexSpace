import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:feature_booking/src/data/models/booking_record_model.dart';
import 'package:feature_booking/src/data/models/booking_request_models.dart';
import 'package:feature_booking/src/data/remote/availability_sse_client.dart';
import 'package:feature_booking/src/data/remote/booking_api.dart';
import 'package:feature_booking/src/data/remote/public_floor_availability_api.dart';
import 'package:feature_booking/src/data/remote/refund_api.dart';
import 'package:feature_booking/src/data/repositories/booking_repository_impl.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockFloorApi extends Mock implements PublicFloorAvailabilityApi {}

class _MockBookingApi extends Mock implements BookingApi {}

class _MockRefundApi extends Mock implements RefundApi {}

class _MockSseClient extends Mock implements AvailabilitySseClient {}

void main() {
  late _MockFloorApi floorApi;
  late _MockBookingApi bookingApi;
  late _MockRefundApi refundApi;
  late _MockSseClient sseClient;
  late BookingRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(
      const HoldResourceRequestModel(
        resourceId: 1,
        startTime: '',
        endTime: '',
        partySize: 1,
        priceType: 'HOURLY',
      ),
    );
    registerFallbackValue(
      const CalculatePriceRequestModel(
        workspaceId: 1,
        resourceId: 1,
        startTime: '',
        endTime: '',
        priceType: 'HOURLY',
      ),
    );
    registerFallbackValue(const CancelBookingRequestModel());
  });

  setUp(() {
    floorApi = _MockFloorApi();
    bookingApi = _MockBookingApi();
    refundApi = _MockRefundApi();
    sseClient = _MockSseClient();
    repository = BookingRepositoryImpl(
      floorApi,
      bookingApi,
      refundApi,
      sseClient,
    );
  });

  test('holdResource maps 409 response to ConflictFailure', () async {
    final req = RequestOptions(path: '/api/v1/bookings/hold');
    when(() => bookingApi.holdResource(any())).thenThrow(
      DioException(
        requestOptions: req,
        response: Response(
          requestOptions: req,
          statusCode: 409,
          data: {'message': 'Chỗ ngồi đã được giữ bởi người khác'},
        ),
        type: DioExceptionType.badResponse,
      ),
    );

    final res = await repository.holdResource(
      resourceId: 42,
      startTime: '2026-12-04T09:00:00',
      endTime: '2026-12-04T12:00:00',
      partySize: 1,
      priceType: PriceType.hourly,
    );

    expect(
      res,
      isA<Err<HoldResourceResult>>().having(
        (e) => e.failure,
        'failure',
        isA<ConflictFailure>(),
      ),
    );
  });

  test('getMyBookings maps PagedResponse cleanly', () async {
    final dto = BookingResponseModel.fromJson({
      'id': 501,
      'bookingCode': 'BK-261203-01',
      'status': 'CONFIRMED',
      'finalPrice': 120000,
      'qrTokenHash': 'hash-xyz',
    });
    when(() => bookingApi.getMyBookings(null, 1, 12)).thenAnswer(
      (_) async => ApiResponse(
        data: PagedResponse(
          listObjects: [dto],
          pageNumber: 1,
          pageSize: 12,
          totalRecords: 1,
          totalPages: 1,
        ),
      ),
    );

    final res = await repository.getMyBookings();
    expect(res, isA<Ok<BookingPage>>());
    final page = (res as Ok<BookingPage>).value;
    expect(page.items.single.bookingCode, 'BK-261203-01');
    expect(page.items.single.status, BookingStatus.confirmed);
  });
}
