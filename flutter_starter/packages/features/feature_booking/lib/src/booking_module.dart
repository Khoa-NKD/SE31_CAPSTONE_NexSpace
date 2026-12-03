import 'package:core/module.dart';
import 'package:dio/dio.dart';
import 'package:feature_booking/src/data/remote/availability_sse_client.dart';
import 'package:feature_booking/src/data/remote/booking_api.dart';
import 'package:feature_booking/src/data/remote/public_floor_availability_api.dart';
import 'package:feature_booking/src/data/remote/refund_api.dart';
import 'package:feature_booking/src/data/repositories/booking_repository_impl.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/repositories/booking_repository.dart';
import 'package:feature_booking/src/presentation/cubit/booking_confirmation_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/booking_review_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/my_bookings_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/my_refunds_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/seats_selection_cubit.dart';
import 'package:feature_booking/src/presentation/pages/booking_confirmation_page.dart';
import 'package:feature_booking/src/presentation/pages/booking_review_page.dart';
import 'package:feature_booking/src/presentation/pages/my_bookings_page.dart';
import 'package:feature_booking/src/presentation/pages/my_refunds_page.dart';
import 'package:feature_booking/src/presentation/pages/seats_selection_page.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class BookingModule implements FeatureModule {
  const BookingModule();

  @override
  void registerDependencies(GetIt getIt) {
    getIt
      ..registerLazySingleton(() => PublicFloorAvailabilityApi(getIt<Dio>()))
      ..registerLazySingleton(() => BookingApi(getIt<Dio>()))
      ..registerLazySingleton(() => RefundApi(getIt<Dio>()))
      ..registerLazySingleton(() => AvailabilitySseClient(getIt<Dio>()))
      ..registerLazySingleton<BookingRepository>(
        () => BookingRepositoryImpl(
          getIt<PublicFloorAvailabilityApi>(),
          getIt<BookingApi>(),
          getIt<RefundApi>(),
          getIt<AvailabilitySseClient>(),
        ),
      )
      ..registerFactory(() => SeatsSelectionCubit(getIt<BookingRepository>()))
      ..registerFactory(() => BookingReviewCubit(getIt<BookingRepository>()))
      ..registerFactory(
        () => BookingConfirmationCubit(getIt<BookingRepository>()),
      )
      ..registerFactory(() => MyBookingsCubit(getIt<BookingRepository>()))
      ..registerFactory(() => MyRefundsCubit(getIt<BookingRepository>()));
  }

  @override
  List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.workspaceSeats,
      builder: (context, state) {
        final raw = state.pathParameters['id'] ?? '0';
        final cleaned = raw.toUpperCase().startsWith('WS-')
            ? raw.substring(3)
            : raw;
        final params = state.uri.queryParameters;
        return SeatsSelectionPage(
          workspaceId: int.tryParse(cleaned) ?? 0,
          startTime: params['startTime'] ?? _defaultStart(),
          endTime: params['endTime'] ?? _defaultEnd(),
          priceType: _parsePriceType(params['priceType']),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.bookingReview,
      builder: (context, state) {
        final p = state.uri.queryParameters;
        return BookingReviewPage(
          workspaceId: int.tryParse(p['workspaceId'] ?? ''),
          resourceId: int.tryParse(p['resourceId'] ?? ''),
          bookingId: int.tryParse(p['bookingId'] ?? ''),
          bookingCode: p['bookingCode'],
          startTime: p['startTime'],
          endTime: p['endTime'],
          priceType: _parsePriceType(p['priceType']),
          partySize: int.tryParse(p['partySize'] ?? '') ?? 1,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.bookingConfirmation,
      builder: (context, state) {
        final p = state.uri.queryParameters;
        return BookingConfirmationPage(
          bookingId: int.tryParse(p['bookingId'] ?? ''),
          bookingCode: p['bookingCode'],
        );
      },
    ),
    GoRoute(
      path: AppRoutes.myBookings,
      builder: (context, state) => const MyBookingsPage(),
    ),
    GoRoute(
      path: AppRoutes.myRefunds,
      builder: (context, state) => const MyRefundsPage(),
    ),
  ];

  static PriceType _parsePriceType(String? raw) => switch (raw?.toUpperCase()) {
    'DAILY' => PriceType.daily,
    'MONTHLY' => PriceType.monthly,
    _ => PriceType.hourly,
  };

  static String _defaultStart() {
    final dt = DateTime.now().add(const Duration(hours: 1));
    return '${dt.year}-${_two(dt.month)}-${_two(dt.day)}T${_two(dt.hour)}:00:00';
  }

  static String _defaultEnd() {
    final dt = DateTime.now().add(const Duration(hours: 4));
    return '${dt.year}-${_two(dt.month)}-${_two(dt.day)}T${_two(dt.hour)}:00:00';
  }

  static String _two(int n) => n.toString().padLeft(2, '0');
}
