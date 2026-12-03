enum AiToneMode { polite, concise, translateEn, translateVi }

class BookingConversation {
  const BookingConversation({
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
}

class BookingChatMessage {
  const BookingChatMessage({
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

  BookingChatMessage copyWith({bool? isRead}) => BookingChatMessage(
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
    isRead: isRead ?? this.isRead,
    createdAt: createdAt,
  );
}

class AiSmartReplies {
  const AiSmartReplies({this.suggestions = const [], this.contextSummary});

  final List<String> suggestions;
  final String? contextSummary;
}

class AiToneAdjustment {
  const AiToneAdjustment({
    this.originalText = '',
    this.adjustedText = '',
    this.mode = '',
  });

  final String originalText;
  final String adjustedText;
  final String mode;
}
