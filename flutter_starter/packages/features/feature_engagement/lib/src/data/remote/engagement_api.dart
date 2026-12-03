import 'package:dio/dio.dart';
import 'package:feature_engagement/src/data/models/chat_models.dart';
import 'package:feature_engagement/src/data/models/chatbot_models.dart';
import 'package:feature_engagement/src/data/models/notification_models.dart';
import 'package:network/network.dart';
import 'package:retrofit/retrofit.dart';

part 'engagement_api.g.dart';

@RestApi()
abstract class EngagementApi {
  factory EngagementApi(Dio dio) = _EngagementApi;

  @GET('/api/v1/customer/notifications')
  Future<ApiResponse<PagedResponse<UserNotificationModel>>> getNotifications({
    @Query('unreadOnly') bool? unreadOnly,
    @Query('page') int page = 1,
    @Query('size') int size = 15,
  });

  @GET('/api/v1/customer/notifications/unread-count')
  Future<ApiResponse<UnreadCountModel>> getUnreadNotificationCount();

  @PATCH('/api/v1/customer/notifications/{id}/read')
  Future<void> markNotificationRead(@Path('id') int id);

  @PATCH('/api/v1/customer/notifications/read-all')
  Future<void> markAllNotificationsRead();

  @POST('/api/v1/customer/notifications/seed-demo')
  Future<void> seedDemoNotifications();

  @POST('/api/v1/chat/conversations/booking/{bookingId}')
  Future<ApiResponse<BookingConversationModel>> getOrCreateConversation(
    @Path('bookingId') int bookingId,
  );

  @GET('/api/v1/chat/conversations/{conversationId}')
  Future<ApiResponse<BookingConversationModel>> getConversationById(
    @Path('conversationId') int conversationId,
  );

  @GET('/api/v1/chat/conversations')
  Future<ApiResponse<PagedResponse<BookingConversationModel>>>
  getConversations({
    @Query('role') String role = 'CUSTOMER',
    @Query('page') int page = 1,
    @Query('size') int size = 20,
  });

  @GET('/api/v1/chat/conversations/{conversationId}/messages')
  Future<ApiResponse<PagedResponse<BookingChatMessageModel>>> getMessages(
    @Path('conversationId') int conversationId, {
    @Query('page') int page = 1,
    @Query('size') int size = 50,
  });

  @POST('/api/v1/chat/conversations/{conversationId}/messages')
  Future<ApiResponse<BookingChatMessageModel>> sendMessage(
    @Path('conversationId') int conversationId,
    @Body() SendChatMessageRequestModel body,
  );

  @POST('/api/v1/chat/conversations/{conversationId}/read')
  Future<void> markConversationRead(@Path('conversationId') int conversationId);

  @POST('/api/v1/chat/conversations/{conversationId}/ai/smart-replies')
  Future<ApiResponse<AiSmartRepliesModel>> generateSmartReplies(
    @Path('conversationId') int conversationId,
  );

  @POST('/api/v1/chat/conversations/{conversationId}/ai/tone')
  Future<ApiResponse<AiToneAdjustmentModel>> adjustTone(
    @Path('conversationId') int conversationId,
    @Body() AiToneAdjustmentRequestModel body,
  );

  @POST('/api/v1/public/chat')
  Future<ApiResponse<ChatbotResponseModel>> askNexBot(
    @Body() ChatbotRequestModel body,
  );
}
