// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingConversationModel _$BookingConversationModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BookingConversationModel', json, ($checkedConvert) {
  final val = BookingConversationModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    bookingId: $checkedConvert('bookingId', (v) => (v as num?)?.toInt()),
    bookingCode: $checkedConvert('bookingCode', (v) => v as String?),
    bookingStatus: $checkedConvert('bookingStatus', (v) => v as String?),
    workspaceId: $checkedConvert('workspaceId', (v) => (v as num?)?.toInt()),
    workspaceName: $checkedConvert('workspaceName', (v) => v as String?),
    workspaceAddress: $checkedConvert('workspaceAddress', (v) => v as String?),
    customerId: $checkedConvert('customerId', (v) => (v as num?)?.toInt()),
    customerName: $checkedConvert('customerName', (v) => v as String?),
    customerAvatarUrl: $checkedConvert(
      'customerAvatarUrl',
      (v) => v as String?,
    ),
    organizerId: $checkedConvert('organizerId', (v) => (v as num?)?.toInt()),
    organizerName: $checkedConvert('organizerName', (v) => v as String?),
    organizerAvatarUrl: $checkedConvert(
      'organizerAvatarUrl',
      (v) => v as String?,
    ),
    lastMessageAt: $checkedConvert('lastMessageAt', (v) => v as String?),
    lastMessagePreview: $checkedConvert(
      'lastMessagePreview',
      (v) => v as String?,
    ),
    unreadCount: $checkedConvert(
      'unreadCount',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    createdAt: $checkedConvert('createdAt', (v) => v as String?),
  );
  return val;
});

BookingChatMessageModel _$BookingChatMessageModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BookingChatMessageModel', json, ($checkedConvert) {
  final val = BookingChatMessageModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    conversationId: $checkedConvert(
      'conversationId',
      (v) => (v as num).toInt(),
    ),
    senderId: $checkedConvert('senderId', (v) => (v as num?)?.toInt()),
    senderName: $checkedConvert('senderName', (v) => v as String?),
    senderRole: $checkedConvert('senderRole', (v) => v as String?),
    senderAvatarUrl: $checkedConvert('senderAvatarUrl', (v) => v as String?),
    messageType: $checkedConvert('messageType', (v) => v as String? ?? 'TEXT'),
    content: $checkedConvert('content', (v) => v as String? ?? ''),
    attachmentUrl: $checkedConvert('attachmentUrl', (v) => v as String?),
    attachmentName: $checkedConvert('attachmentName', (v) => v as String?),
    isRead: $checkedConvert('isRead', (v) => v as bool? ?? false),
    createdAt: $checkedConvert('createdAt', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$SendChatMessageRequestModelToJson(
  SendChatMessageRequestModel instance,
) => <String, dynamic>{
  'content': instance.content,
  'messageType': instance.messageType,
};

AiSmartRepliesModel _$AiSmartRepliesModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AiSmartRepliesModel', json, ($checkedConvert) {
      final val = AiSmartRepliesModel(
        suggestions: $checkedConvert(
          'suggestions',
          (v) =>
              (v as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
        ),
        contextSummary: $checkedConvert('contextSummary', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$AiToneAdjustmentRequestModelToJson(
  AiToneAdjustmentRequestModel instance,
) => <String, dynamic>{'text': instance.text, 'mode': instance.mode};

AiToneAdjustmentModel _$AiToneAdjustmentModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AiToneAdjustmentModel', json, ($checkedConvert) {
  final val = AiToneAdjustmentModel(
    originalText: $checkedConvert('originalText', (v) => v as String? ?? ''),
    adjustedText: $checkedConvert('adjustedText', (v) => v as String? ?? ''),
    mode: $checkedConvert('mode', (v) => v as String? ?? ''),
  );
  return val;
});
