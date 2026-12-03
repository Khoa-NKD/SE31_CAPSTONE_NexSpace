import 'package:core/core.dart';
import 'package:feature_booking/src/data/models/booking_enums.dart';
import 'package:feature_booking/src/data/models/booking_request_models.dart';
import 'package:feature_booking/src/data/remote/availability_sse_client.dart';
import 'package:feature_booking/src/data/remote/booking_api.dart';
import 'package:feature_booking/src/data/remote/public_floor_availability_api.dart';
import 'package:feature_booking/src/data/remote/refund_api.dart';
import 'package:feature_booking/src/data/repositories/refund_repository_helper.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/domain/entities/refund.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:network/network.dart';

class BookingRepositoryImpl implements BookingRepository {
  BookingRepositoryImpl(
    this._floorApi,
    this._bookingApi,
    RefundApi refundApi,
    this._sseClient,
  ) : _refundHelper = RefundRepositoryHelper(refundApi);

  final PublicFloorAvailabilityApi _floorApi;
  final BookingApi _bookingApi;
  final AvailabilitySseClient _sseClient;
  final RefundRepositoryHelper _refundHelper;

  @override
  Future<Result<List<FloorPlanLayout>>> getFloorMaps(int workspaceId) =>
      guard(() async {
        final res = await _floorApi.getFloorMaps(workspaceId);
        return res.data.map((e) => e.toEntity()).toList();
      });

  @override
  Future<Result<PublicResourceDetail>> getResourceDetail({
    required int workspaceId,
    required int resourceId,
  }) => guard(() async {
    final res = await _floorApi.getResourceDetail(workspaceId, resourceId);
    return res.data.toEntity();
  });

  @override
  Future<Result<List<ResourceAvailability>>> getFloorAvailability({
    required int workspaceId,
    required String startTime,
    required String endTime,
    int? floorId,
  }) => guard(() async {
    final res = await _floorApi.getAvailability(
      workspaceId,
      startTime,
      endTime,
      floorId,
    );
    return res.data.map((e) => e.toEntity()).toList();
  });

  @override
  Stream<AvailabilitySseEvent> streamAvailabilityEvents(int workspaceId) =>
      _sseClient.streamForWorkspace(workspaceId);

  @override
  Future<Result<List<BookingAddonOption>>> getWorkspaceAddons(
    int workspaceId,
  ) => guard(() async {
    final res = await _floorApi.getWorkspaceAddons(workspaceId);
    return res.data.map((e) => e.toEntity()).toList();
  });

  @override
  Future<Result<PriceCalculation>> calculatePrice({
    required int workspaceId,
    required int resourceId,
    required String startTime,
    required String endTime,
    required PriceType priceType,
    List<int> amenityIds = const [],
  }) => guard(() async {
    final res = await _bookingApi.calculatePrice(
      CalculatePriceRequestModel(
        workspaceId: workspaceId,
        resourceId: resourceId,
        startTime: startTime,
        endTime: endTime,
        priceType: priceTypeToWire(priceType),
        amenityIds: amenityIds,
      ),
    );
    return res.data.toEntity();
  });

  @override
  Future<Result<HoldResourceResult>> getHoldQuota() => guard(() async {
    final res = await _bookingApi.getHoldQuota();
    return res.data.toEntity();
  });

  @override
  Future<Result<HoldResourceResult>> holdResource({
    required int resourceId,
    required String startTime,
    required String endTime,
    required int partySize,
    required PriceType priceType,
    List<int> amenityIds = const [],
    String? notes,
    String? turnstileToken,
  }) => guard(() async {
    final res = await _bookingApi.holdResource(
      HoldResourceRequestModel(
        resourceId: resourceId,
        startTime: startTime,
        endTime: endTime,
        partySize: partySize,
        priceType: priceTypeToWire(priceType),
        amenityIds: amenityIds,
        notes: notes,
        turnstileToken: turnstileToken,
      ),
    );
    return res.data.toEntity();
  });

  @override
  Future<Result<HoldResourceResult>> releaseHold(int bookingId) =>
      guard(() async {
        final res = await _bookingApi.releaseHold(bookingId);
        return res.data.toEntity();
      });

  @override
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
  }) => guard(() async {
    final res = await _bookingApi.createBooking(
      CreateBookingRequestModel(
        workspaceId: workspaceId,
        resourceId: resourceId,
        startTime: startTime,
        endTime: endTime,
        partySize: partySize,
        priceType: priceTypeToWire(priceType),
        amenityIds: amenityIds,
        notes: notes,
        turnstileToken: turnstileToken,
      ),
    );
    return res.data.toEntity();
  });

  @override
  Future<Result<BookingRecord>> updateBookingAddons({
    required int bookingId,
    required List<int> amenityIds,
  }) => guard(() async {
    final res = await _bookingApi.updateAddons(
      bookingId,
      BookingAddonRequestModel(amenityIds: amenityIds),
    );
    return res.data.toEntity();
  });

  @override
  Future<Result<BookingPage>> getMyBookings({
    BookingStatus? status,
    int page = 1,
    int size = 12,
  }) => guard(() async {
    final res = await _bookingApi.getMyBookings(
      status == null ? null : bookingStatusToQuery(status),
      page,
      size,
    );
    final paged = res.data;
    return BookingPage(
      items: paged.items.map((e) => e.toEntity()).toList(),
      page: paged.currentPage,
      totalElements: paged.total,
      hasNext: paged.hasNext,
    );
  });

  @override
  Future<Result<BookingRecord>> getBookingById(int bookingId) =>
      guard(() async {
        final res = await _bookingApi.getBookingById(bookingId);
        return res.data.toEntity();
      });

  @override
  Future<Result<BookingRecord>> getBookingByCode(String bookingCode) =>
      guard(() async {
        final res = await _bookingApi.getBookingByCode(bookingCode);
        return res.data.toEntity();
      });

  @override
  Future<Result<CancellationPreview>> getCancellationPreview(int bookingId) =>
      guard(() async {
        final res = await _bookingApi.getCancellationPreview(bookingId);
        return res.data.toEntity();
      });

  @override
  Future<Result<BookingRecord>> cancelBooking({
    required int bookingId,
    String? reason,
    String? bankName,
    String? bankBin,
    String? bankAccountNumber,
    String? bankAccountName,
  }) => guard(() async {
    final res = await _bookingApi.cancelBooking(
      bookingId,
      CancelBookingRequestModel(
        reason: reason,
        bankName: bankName,
        bankBin: bankBin,
        bankAccountNumber: bankAccountNumber,
        bankAccountName: bankAccountName,
      ),
    );
    return res.data.toEntity();
  });

  @override
  Future<Result<List<BankOption>>> getBankCatalog() =>
      _refundHelper.getBankCatalog();

  @override
  Future<Result<RefundPage>> getMyRefunds({
    RefundStatus? status,
    int page = 1,
    int size = 12,
  }) => _refundHelper.getMyRefunds(status: status, page: page, size: size);

  @override
  Future<Result<RefundRequestRecord>> updateRefundBankInfo({
    required int refundId,
    required String bankName,
    required String bankBin,
    required String bankAccountNumber,
    required String bankAccountName,
  }) => _refundHelper.updateRefundBankInfo(
    refundId: refundId,
    bankName: bankName,
    bankBin: bankBin,
    bankAccountNumber: bankAccountNumber,
    bankAccountName: bankAccountName,
  );

  @override
  Future<Result<RefundRequestRecord>> createRefundComplaint({
    required int bookingId,
    required String reason,
    String? bankName,
    String? bankBin,
    String? bankAccountNumber,
    String? bankAccountName,
  }) => _refundHelper.createRefundComplaint(
    bookingId: bookingId,
    reason: reason,
    bankName: bankName,
    bankBin: bankBin,
    bankAccountNumber: bankAccountNumber,
    bankAccountName: bankAccountName,
  );
}
