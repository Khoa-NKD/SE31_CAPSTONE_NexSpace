import 'package:core/module.dart';
import 'package:dio/dio.dart';
import 'package:feature_payment/src/data/remote/payment_api.dart';
import 'package:feature_payment/src/data/repositories/payment_repository_impl.dart';
import 'package:feature_payment/src/domain/repositories/payment_repository.dart';
import 'package:feature_payment/src/presentation/cubit/invoice_receipt_cubit.dart';
import 'package:feature_payment/src/presentation/cubit/payment_checkout_cubit.dart';
import 'package:feature_payment/src/presentation/cubit/payment_history_cubit.dart';
import 'package:feature_payment/src/presentation/pages/invoice_receipt_page.dart';
import 'package:feature_payment/src/presentation/pages/payment_checkout_page.dart';
import 'package:feature_payment/src/presentation/pages/payment_history_page.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class PaymentModule implements FeatureModule {
  const PaymentModule();

  @override
  void registerDependencies(GetIt getIt) {
    getIt
      ..registerLazySingleton(() => PaymentApi(getIt<Dio>()))
      ..registerLazySingleton<PaymentRepository>(
        () => PaymentRepositoryImpl(getIt<PaymentApi>(), getIt<Dio>()),
      )
      ..registerFactory(() => PaymentCheckoutCubit(getIt<PaymentRepository>()))
      ..registerFactory(() => PaymentHistoryCubit(getIt<PaymentRepository>()))
      ..registerFactory(() => InvoiceReceiptCubit(getIt<PaymentRepository>()));
  }

  @override
  List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.paymentCheckout,
      builder: (context, state) {
        final params = state.uri.queryParameters;
        final bookingId = int.tryParse(params['bookingId'] ?? '') ?? 0;
        return PaymentCheckoutPage(
          bookingId: bookingId,
          bookingCode: params['bookingCode'],
          seatCode: params['seatCode'],
          serverTime: params['serverTime'],
          holdExpiresAt: params['holdExpiresAt'],
        );
      },
    ),
    GoRoute(
      path: AppRoutes.paymentHistory,
      builder: (context, state) => const PaymentHistoryPage(),
    ),
    GoRoute(
      path: AppRoutes.paymentReceipt,
      builder: (context, state) {
        final params = state.uri.queryParameters;
        final bookingId = int.tryParse(params['bookingId'] ?? '') ?? 0;
        return InvoiceReceiptPage(
          bookingId: bookingId,
          bookingCode: params['bookingCode'],
        );
      },
    ),
  ];
}
