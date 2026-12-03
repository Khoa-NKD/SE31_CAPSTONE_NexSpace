import 'package:core/core.dart';
import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:feature_engagement/src/domain/entities/chatbot.dart';
import 'package:feature_engagement/src/domain/entities/notification.dart';

class NotificationPage {
  const NotificationPage({
    this.items = const [],
    this.page = 1,
    this.totalElements = 0,
    this.hasNext = false,
  });

  final List<UserNotification> items;
  final int page;
  final int totalElements;
  final bool hasNext;
}

class ConversationPage {
  const ConversationPage({
    this.items = const [],
    this.page = 1,
    this.totalElements = 0,
    this.hasNext = false,
  });

  final List<BookingConversation> items;
  final int page;
  final int totalElements;
  final bool hasNext;
}

class ChatMessagesPage {
  const ChatMessagesPage({
    this.items = const [],
    this.page = 1,
    this.totalElements = 0,
    this.hasNext = false,
  });

  final List<BookingChatMessage> items;
  final int page;
  final int totalElements;
  final bool hasNext;
}

abstract interface class EngagementRepository {
  Future<Result<NotificationPage>> getNotifications({
    bool? unreadOnly,
    int page = 1,
    int size = 15,
  });

  Future<Result<int>> getUnreadNotificationCount();

  Future<Result<void>> markNotificationRead(int id);

  Future<Result<void>> markAllNotificationsRead();

  Future<Result<void>> seedDemoNotifications();

  Future<Result<BookingConversation>> getOrCreateConversation(int bookingId);

  Future<Result<BookingConversation>> getConversationById(int conversationId);

  Future<Result<ConversationPage>> getConversations({
    int page = 1,
    int size = 20,
  });

  Future<Result<ChatMessagesPage>> getMessages(
    int conversationId, {
    int page = 1,
    int size = 50,
  });

  Future<Result<BookingChatMessage>> sendMessage({
    required int conversationId,
    required String content,
  });

  Future<Result<void>> markConversationRead(int conversationId);

  Future<Result<AiSmartReplies>> generateSmartReplies(int conversationId);

  Future<Result<AiToneAdjustment>> adjustTone({
    required int conversationId,
    required String text,
    required AiToneMode mode,
  });

  Future<Result<NexBotReply>> askNexBot({
    required String message,
    List<NexBotHistoryItem> history = const [],
    String userRole = 'CUSTOMER',
    int? workspaceId,
    String? currentPath,
  });
}
