import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_engagement/src/data/remote/stomp_chat_client.dart';
import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:feature_engagement/src/domain/entities/chatbot.dart';
import 'package:feature_engagement/src/domain/entities/notification.dart';
import 'package:feature_engagement/src/domain/repositories/engagement_repository.dart';
import 'package:feature_engagement/src/presentation/cubit/booking_chat_cubit.dart';
import 'package:feature_engagement/src/presentation/cubit/nexbot_cubit.dart';
import 'package:feature_engagement/src/presentation/cubit/notifications_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockEngagementRepo extends Mock implements EngagementRepository {}

class _MockStompClient extends Mock implements StompChatClient {}

class _FakeSessionReader implements SessionReader {
  @override
  SessionSnapshot get current =>
      const SessionSnapshot(userId: '7', role: 'CUSTOMER');

  @override
  Stream<SessionSnapshot> get changes => const Stream.empty();

  @override
  bool get isAuthenticated => true;

  @override
  String? get userId => '7';

  @override
  String? get role => 'CUSTOMER';
}

void main() {
  late _MockEngagementRepo repo;
  late _MockStompClient stomp;

  setUp(() {
    repo = _MockEngagementRepo();
    stomp = _MockStompClient();
  });

  test(
    'NotificationsCubit loads inbox and decrements unreadCount on read',
    () async {
      when(
        () => repo.getNotifications(unreadOnly: null, page: 1, size: 15),
      ).thenAnswer(
        (_) async => const Ok(
          NotificationPage(
            items: [
              UserNotification(id: 1, title: 'A', content: 'Body', read: false),
            ],
            page: 1,
            totalElements: 1,
          ),
        ),
      );
      when(
        () => repo.getUnreadNotificationCount(),
      ).thenAnswer((_) async => const Ok(1));
      when(
        () => repo.markNotificationRead(1),
      ).thenAnswer((_) async => const Ok(null));

      final cubit = NotificationsCubit(repo);
      await cubit.load();
      expect(cubit.state.unreadCount, 1);

      await cubit.markAsRead(1);
      expect(cubit.state.unreadCount, 0);
      expect(cubit.state.items.single.read, true);
      await cubit.close();
    },
  );

  test(
    'BookingChatCubit connects STOMP and deduplicates incoming messages',
    () async {
      final socketCtrl = StreamController<StompChatEvent>();
      when(() => repo.getOrCreateConversation(42)).thenAnswer(
        (_) async => const Ok(BookingConversation(id: 99, bookingId: 42)),
      );
      when(() => repo.getMessages(99, page: 1, size: 50)).thenAnswer(
        (_) async => const Ok(
          ChatMessagesPage(
            items: [
              BookingChatMessage(id: 1, conversationId: 99, content: 'Hi'),
            ],
          ),
        ),
      );
      when(
        () => repo.markConversationRead(99),
      ).thenAnswer((_) async => const Ok(null));
      when(
        () => stomp.connect(conversationId: 99, userId: 7),
      ).thenAnswer((_) => socketCtrl.stream);

      final cubit = BookingChatCubit(repo, stomp, _FakeSessionReader());
      await cubit.initialize(bookingId: 42);

      socketCtrl.add(const StompConnectionChanged(true));
      socketCtrl.add(
        const StompMessageReceived(
          BookingChatMessage(
            id: 2,
            conversationId: 99,
            senderId: 8,
            content: 'Hello',
          ),
        ),
      );
      socketCtrl.add(
        const StompMessageReceived(
          BookingChatMessage(
            id: 2,
            conversationId: 99,
            senderId: 8,
            content: 'Hello',
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state.isSocketConnected, true);
      expect(cubit.state.messages.length, 2);
      expect(cubit.state.messages.first.content, 'Hello');

      await cubit.close();
      await socketCtrl.close();
    },
  );

  test('NexBotCubit initializes welcome and appends reply', () async {
    when(
      () => repo.askNexBot(
        message: 'Giá thuê?',
        history: any(named: 'history'),
        workspaceId: null,
        currentPath: null,
      ),
    ).thenAnswer(
      (_) async => const Ok(
        NexBotReply(
          reply: 'Từ 25.000đ/giờ.',
          suggestedQuestions: ['Có phòng họp không?'],
        ),
      ),
    );

    final cubit = NexBotCubit(repo)..initialize();
    expect(cubit.state.messages.length, 1);

    await cubit.ask('Giá thuê?');
    expect(cubit.state.messages.length, 3);
    expect(cubit.state.messages.last.content, 'Từ 25.000đ/giờ.');
    await cubit.close();
  });
}
