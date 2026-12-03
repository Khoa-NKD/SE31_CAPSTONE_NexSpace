import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chat_models.g.dart';

@JsonSerializable(createToJson: false)
class BookingConversationModel {
  const BookingConversationModel({
    required this.id,
    this.bookingId,
    this.bookingCode,
    this.bookingStatus,
    this.workspaceId,
    this.workspaceName,
    this.workspaceAddress,
    this.customerId,
    this.customerName,
    this.customerAvatarUrl,
    this.organizerId,
    this.organizerName,
    this.organizerAvatarUrl,
    this.lastMessageAt,
    this.lastMessagePreview,
    this.unreadCount = 0,
    this.createdAt,
  });

  factory BookingConversationModel.fromJson(Map<String, dynamic> json) =>
      _$BookingConversationModelFromJson(json);

  final int id;
  final int? bookingId;
  final String? bookingCode;
  final String? bookingStatus;
  final int? workspaceId;
  final String? workspaceName;
  final String? workspaceAddress;
  final int? customerId;
  final String? customerName;
  final String? customerAvatarUrl;
  final int? organizerId;
  final String? organizerName;
  final String? organizerAvatarUrl;
  final String? lastMessageAt;
  final String? lastMessagePreview;
  final int unreadCount;
  final String? createdAt;

  BookingConversation toEntity() => BookingConversation(
    id: id,
    bookingId: bookingId,
    bookingCode: bookingCode,
    bookingStatus: bookingStatus,
    workspaceId: workspaceId,
    workspaceName: workspaceName,
    workspaceAddress: workspaceAddress,
    customerId: customerId,
    customerName: customerName,
    customerAvatarUrl: customerAvatarUrl,
    organizerId: organizerId,
    organizerName: organizerName,
    organizerAvatarUrl: organizerAvatarUrl,
    lastMessageAt: lastMessageAt,
    lastMessagePreview: lastMessagePreview,
    unreadCount: unreadCount,
    createdAt: createdAt,
  );
}

@JsonSerializable(createToJson: false)
class BookingChatMessageModel {
  const BookingChatMessageModel({
    required this.id,
    required this.conversationId,
    this.senderId,
    this.senderName,
    this.senderRole,
    this.senderAvatarUrl,
    this.messageType = 'TEXT',
    this.content = '',
    this.attachmentUrl,
    this.attachmentName,
    this.isRead = false,
    this.createdAt,
  });

  factory BookingChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$BookingChatMessageModelFromJson(json);

  final int id;
  final int conversationId;
  final int? senderId;
  final String? senderName;
  final String? senderRole;
  final String? senderAvatarUrl;
  final String messageType;
  final String content;
  final String? attachmentUrl;
  final String? attachmentName;
  final bool isRead;
  final String? createdAt;

  BookingChatMessage toEntity() => BookingChatMessage(
    id: id,
    conversationId: conversationId,
    senderId: senderId,
    senderName: senderName,
    senderRole: senderRole,
    senderAvatarUrl: senderAvatarUrl,
    messageType: messageType,
    content: content,
    attachmentUrl: attachmentUrl,
    attachmentName: attachmentName,
    isRead: isRead,
    createdAt: createdAt,
  );
}

@JsonSerializable(createFactory: false)
class SendChatMessageRequestModel {
  const SendChatMessageRequestModel({
    required this.content,
    this.messageType = 'TEXT',
  });

  Map<String, dynamic> toJson() => _$SendChatMessageRequestModelToJson(this);

  final String content;
  final String messageType;
}

@JsonSerializable(createToJson: false)
class AiSmartRepliesModel {
  const AiSmartRepliesModel({this.suggestions = const [], this.contextSummary});

  factory AiSmartRepliesModel.fromJson(Map<String, dynamic> json) =>
      _$AiSmartRepliesModelFromJson(json);

  final List<String> suggestions;
  final String? contextSummary;

  AiSmartReplies toEntity() =>
      AiSmartReplies(suggestions: suggestions, contextSummary: contextSummary);
}

@JsonSerializable(createFactory: false)
class AiToneAdjustmentRequestModel {
  const AiToneAdjustmentRequestModel({required this.text, required this.mode});

  Map<String, dynamic> toJson() => _$AiToneAdjustmentRequestModelToJson(this);

  final String text;
  final String mode;
}

@JsonSerializable(createToJson: false)
class AiToneAdjustmentModel {
  const AiToneAdjustmentModel({
    this.originalText = '',
    this.adjustedText = '',
    this.mode = '',
  });

  factory AiToneAdjustmentModel.fromJson(Map<String, dynamic> json) =>
      _$AiToneAdjustmentModelFromJson(json);

  final String originalText;
  final String adjustedText;
  final String mode;

  AiToneAdjustment toEntity() => AiToneAdjustment(
    originalText: originalText,
    adjustedText: adjustedText,
    mode: mode,
  );
}
