import 'package:core/core.dart';
import 'package:feature_engagement/src/data/models/chat_models.dart';
import 'package:feature_engagement/src/data/models/chatbot_models.dart';
import 'package:feature_engagement/src/data/models/engagement_enums.dart';
import 'package:feature_engagement/src/data/models/notification_models.dart';
import 'package:feature_engagement/src/data/remote/engagement_api.dart';
import 'package:feature_engagement/src/data/repositories/engagement_repository_impl.dart';
import 'package:feature_engagement/src/domain/entities/chatbot.dart';
import 'package:feature_engagement/src/domain/entities/notification.dart';
import 'package:feature_engagement/src/domain/repositories/engagement_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockEngagementApi extends Mock implements EngagementApi {}

void main() {
  late _MockEngagementApi api;
  late EngagementRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(const ChatbotRequestModel(message: 'hi'));
    registerFallbackValue(const SendChatMessageRequestModel(content: 'hi'));
  });

  setUp(() {
    api = _MockEngagementApi();
    repository = EngagementRepositoryImpl(api);
  });

  test('getNotifications maps notification type and unread state', () async {
    when(
      () => api.getNotifications(unreadOnly: null, page: 1, size: 15),
    ).thenAnswer(
      (_) async => const ApiResponse(
        data: PagedResponse(
          content: [
            UserNotificationModel(
              id: 5,
              type: ApiNotificationType.booking,
              title: 'Đặt chỗ thành công',
              content: 'Đơn #BK-5 đã xác nhận',
              relatedEntityType: 'BOOKING',
              relatedEntityId: 5,
              read: false,
            ),
          ],
          page: 1,
          size: 15,
          totalElements: 1,
          totalPages: 1,
        ),
      ),
    );

    final res = await repository.getNotifications();
    expect(res, isA<Ok<NotificationPage>>());
    final item = (res as Ok<NotificationPage>).value.items.single;
    expect(item.type, NotificationType.booking);
    expect(item.read, false);
  });

  test(
    'askNexBot caps history to 10 items and parses suggestedQuestions',
    () async {
      when(() => api.askNexBot(any())).thenAnswer(
        (_) async => const ApiResponse(
          data: ChatbotResponseModel(
            reply: 'Bạn có thể đặt theo giờ hoặc ngày.',
            suggestedQuestions: ['Bảng giá ra sao?'],
            isFallback: false,
          ),
        ),
      );

      final longHistory = List.generate(
        14,
        (i) => NexBotHistoryItem(role: 'user', content: 'msg $i'),
      );
      final res = await repository.askNexBot(
        message: 'Hướng dẫn đặt chỗ',
        history: longHistory,
      );

      expect(res, isA<Ok<NexBotReply>>());
      final captured =
          verify(() => api.askNexBot(captureAny())).captured.single
              as ChatbotRequestModel;
      expect(captured.history.length, 10);
      expect(captured.history.first.content, 'msg 4');
      expect((res as Ok<NexBotReply>).value.suggestedQuestions, [
        'Bảng giá ra sao?',
      ]);
    },
  );
}
