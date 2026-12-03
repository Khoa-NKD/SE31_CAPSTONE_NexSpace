import 'package:core/core.dart';
import 'package:feature_engagement/src/data/models/chat_models.dart';
import 'package:feature_engagement/src/data/models/chatbot_models.dart';
import 'package:feature_engagement/src/data/models/engagement_enums.dart';
import 'package:feature_engagement/src/data/remote/engagement_api.dart';
import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:feature_engagement/src/domain/entities/chatbot.dart';
import 'package:feature_engagement/src/domain/repositories/engagement_repository.dart';
import 'package:network/network.dart';

class EngagementRepositoryImpl implements EngagementRepository {
  const EngagementRepositoryImpl(this._api);

  final EngagementApi _api;

  @override
  Future<Result<NotificationPage>> getNotifications({
    bool? unreadOnly,
    int page = 1,
    int size = 15,
  }) => guard(() async {
    final res = await _api.getNotifications(
      unreadOnly: unreadOnly,
      page: page,
      size: size,
    );
    final raw = res.data;
    final current = raw.currentPage;
    return NotificationPage(
      items: raw.items.map((e) => e.toEntity()).toList(),
      page: current,
      totalElements: raw.total,
      hasNext: raw.hasNext || current < raw.totalPages,
    );
  });

  @override
  Future<Result<int>> getUnreadNotificationCount() => guard(() async {
    final res = await _api.getUnreadNotificationCount();
    return res.data.unreadCount;
  });

  @override
  Future<Result<void>> markNotificationRead(int id) =>
      guard(() => _api.markNotificationRead(id));

  @override
  Future<Result<void>> markAllNotificationsRead() =>
      guard(_api.markAllNotificationsRead);

  @override
  Future<Result<void>> seedDemoNotifications() =>
      guard(_api.seedDemoNotifications);

  @override
  Future<Result<BookingConversation>> getOrCreateConversation(int bookingId) =>
      guard(() async {
        final res = await _api.getOrCreateConversation(bookingId);
        return res.data.toEntity();
      });

  @override
  Future<Result<BookingConversation>> getConversationById(int conversationId) =>
      guard(() async {
        final res = await _api.getConversationById(conversationId);
        return res.data.toEntity();
      });

  @override
  Future<Result<ConversationPage>> getConversations({
    int page = 1,
    int size = 20,
  }) => guard(() async {
    final res = await _api.getConversations(
      role: 'CUSTOMER',
      page: page,
      size: size,
    );
    final raw = res.data;
    final current = raw.currentPage;
    return ConversationPage(
      items: raw.items.map((e) => e.toEntity()).toList(),
      page: current,
      totalElements: raw.total,
      hasNext: raw.hasNext || current < raw.totalPages,
    );
  });

  @override
  Future<Result<ChatMessagesPage>> getMessages(
    int conversationId, {
    int page = 1,
    int size = 50,
  }) => guard(() async {
    final res = await _api.getMessages(conversationId, page: page, size: size);
    final raw = res.data;
    final current = raw.currentPage;
    return ChatMessagesPage(
      items: raw.items.map((e) => e.toEntity()).toList(),
      page: current,
      totalElements: raw.total,
      hasNext: raw.hasNext || current < raw.totalPages,
    );
  });

  @override
  Future<Result<BookingChatMessage>> sendMessage({
    required int conversationId,
    required String content,
  }) => guard(() async {
    final res = await _api.sendMessage(
      conversationId,
      SendChatMessageRequestModel(content: content),
    );
    return res.data.toEntity();
  });

  @override
  Future<Result<void>> markConversationRead(int conversationId) =>
      guard(() => _api.markConversationRead(conversationId));

  @override
  Future<Result<AiSmartReplies>> generateSmartReplies(int conversationId) =>
      guard(() async {
        final res = await _api.generateSmartReplies(conversationId);
        return res.data.toEntity();
      });

  @override
  Future<Result<AiToneAdjustment>> adjustTone({
    required int conversationId,
    required String text,
    required AiToneMode mode,
  }) => guard(() async {
    final res = await _api.adjustTone(
      conversationId,
      AiToneAdjustmentRequestModel(text: text, mode: aiToneModeToWire(mode)),
    );
    return res.data.toEntity();
  });

  @override
  Future<Result<NexBotReply>> askNexBot({
    required String message,
    List<NexBotHistoryItem> history = const [],
    String userRole = 'CUSTOMER',
    int? workspaceId,
    String? currentPath,
  }) => guard(() async {
    final trimmed = history.length > 10
        ? history.sublist(history.length - 10)
        : history;
    final res = await _api.askNexBot(
      ChatbotRequestModel(
        message: message,
        history: trimmed
            .map(
              (h) => ChatbotMessageItemModel(role: h.role, content: h.content),
            )
            .toList(),
        userRole: userRole,
        workspaceId: workspaceId,
        currentPath: currentPath,
      ),
    );
    return res.data.toEntity();
  });
}
