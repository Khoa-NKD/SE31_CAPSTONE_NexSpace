import 'package:core/core.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';

class BookingPage {
  const BookingPage({
    this.items = const [],
    this.page = 1,
    this.totalElements = 0,
    this.hasNext = false,
  });

  final List<BookingRecord> items;
  final int page;
  final int totalElements;
  final bool hasNext;
}

class RefundPage {
  const RefundPage({
    this.items = const [],
    this.page = 1,
    this.totalElements = 0,
    this.hasNext = false,
  });

  final List<RefundRequestRecord> items;
  final int page;
  final int totalElements;
  final bool hasNext;
}

abstract interface class BookingRepository {
  Future<Result<List<FloorPlanLayout>>> getFloorMaps(int workspaceId);

  Future<Result<PublicResourceDetail>> getResourceDetail({
    required int workspaceId,
    required int resourceId,
  });

  Future<Result<List<ResourceAvailability>>> getFloorAvailability({
    required int workspaceId,
    required String startTime,
    required String endTime,
    int? floorId,
  });

  Stream<AvailabilitySseEvent> streamAvailabilityEvents(int workspaceId);

  Future<Result<List<BookingAddonOption>>> getWorkspaceAddons(int workspaceId);

  Future<Result<PriceCalculation>> calculatePrice({
    required int workspaceId,
    required int resourceId,
    required String startTime,
    required String endTime,
    required PriceType priceType,
    List<int> amenityIds = const [],
  });

  Future<Result<HoldResourceResult>> getHoldQuota();

  Future<Result<HoldResourceResult>> holdResource({
    required int resourceId,
    required String startTime,
    required String endTime,
    required int partySize,
    required PriceType priceType,
    List<int> amenityIds = const [],
    String? notes,
    String? turnstileToken,
  });

  Future<Result<HoldResourceResult>> releaseHold(int bookingId);

  Future<Result<BookingRecord>> createBooking({
    required int workspaceId,
    required int resourceId,
    required String startTime,
    required String endTime,
    required int partySize,
    required PriceType priceType,
    List<int> amenityIds = const [],
    String? notes,
    String? turnstileToken,
  });

  Future<Result<BookingRecord>> updateBookingAddons({
    required int bookingId,
    required List<int> amenityIds,
  });

  Future<Result<BookingPage>> getMyBookings({
    BookingStatus? status,
    int page = 1,
    int size = 12,
  });

  Future<Result<BookingRecord>> getBookingById(int bookingId);

  Future<Result<BookingRecord>> getBookingByCode(String bookingCode);

  Future<Result<CancellationPreview>> getCancellationPreview(int bookingId);

  Future<Result<BookingRecord>> cancelBooking({
    required int bookingId,
    String? reason,
    String? bankName,
    String? bankBin,
    String? bankAccountNumber,
    String? bankAccountName,
  });

  Future<Result<List<BankOption>>> getBankCatalog();

  Future<Result<RefundPage>> getMyRefunds({
    RefundStatus? status,
    int page = 1,
    int size = 12,
  });

  Future<Result<RefundRequestRecord>> updateRefundBankInfo({
    required int refundId,
    required String bankName,
    required String bankBin,
    required String bankAccountNumber,
    required String bankAccountName,
  });

  Future<Result<RefundRequestRecord>> createRefundComplaint({
    required int bookingId,
    required String reason,
    String? bankName,
    String? bankBin,
    String? bankAccountNumber,
    String? bankAccountName,
  });
}
