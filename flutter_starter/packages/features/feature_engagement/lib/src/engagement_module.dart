import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:dio/dio.dart';
import 'package:feature_engagement/src/data/remote/engagement_api.dart';
import 'package:feature_engagement/src/data/remote/stomp_chat_client.dart';
import 'package:feature_engagement/src/data/repositories/engagement_repository_impl.dart';
import 'package:feature_engagement/src/domain/repositories/engagement_repository.dart';
import 'package:feature_engagement/src/presentation/cubit/booking_chat_cubit.dart';
import 'package:feature_engagement/src/presentation/cubit/chat_inbox_cubit.dart';
import 'package:feature_engagement/src/presentation/cubit/nexbot_cubit.dart';
import 'package:feature_engagement/src/presentation/cubit/notifications_cubit.dart';
import 'package:feature_engagement/src/presentation/pages/booking_chat_page.dart';
import 'package:feature_engagement/src/presentation/pages/chat_inbox_page.dart';
import 'package:feature_engagement/src/presentation/pages/nexbot_page.dart';
import 'package:feature_engagement/src/presentation/pages/notifications_page.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:network/network.dart';

class EngagementModule implements FeatureModule {
  const EngagementModule();

  @override
  void registerDependencies(GetIt getIt) {
    getIt
      ..registerLazySingleton(() => EngagementApi(getIt<Dio>()))
      ..registerLazySingleton<EngagementRepository>(
        () => EngagementRepositoryImpl(getIt<EngagementApi>()),
      )
      ..registerLazySingleton(
        () => StompChatClient(
          baseUrl: getIt<AppEnvironmentConfig>().apiBaseUrl,
          tokenStore: getIt<TokenStore>(),
        ),
      )
      ..registerFactory(() => NotificationsCubit(getIt<EngagementRepository>()))
      ..registerFactory(
        () => ChatInboxCubit(
          getIt<EngagementRepository>(),
          getIt<StompChatClient>(),
          getIt<SessionReader>(),
        ),
      )
      ..registerFactory(
        () => BookingChatCubit(
          getIt<EngagementRepository>(),
          getIt<StompChatClient>(),
          getIt<SessionReader>(),
        ),
      )
      ..registerFactory(() => NexBotCubit(getIt<EngagementRepository>()));
  }

  @override
  List<RouteBase> get routes => [
    GoRoute(
      path: AppRoutes.notifications,
      builder: (context, state) => const NotificationsPage(),
    ),
    GoRoute(
      path: AppRoutes.chatInbox,
      builder: (context, state) => const ChatInboxPage(),
    ),
    GoRoute(
      path: AppRoutes.chatThread,
      builder: (context, state) {
        final params = state.uri.queryParameters;
        return BookingChatPage(
          conversationId: int.tryParse(params['conversationId'] ?? ''),
          bookingId: int.tryParse(params['bookingId'] ?? ''),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.nexBot,
      builder: (context, state) {
        final params = state.uri.queryParameters;
        return NexBotPage(
          workspaceId: int.tryParse(params['workspaceId'] ?? ''),
          currentPath: params['currentPath'],
        );
      },
    ),
  ];
}
