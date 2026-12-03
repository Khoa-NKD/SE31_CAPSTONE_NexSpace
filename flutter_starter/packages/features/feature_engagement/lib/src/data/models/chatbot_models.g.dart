// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chatbot_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$ChatbotMessageItemModelToJson(
  ChatbotMessageItemModel instance,
) => <String, dynamic>{'role': instance.role, 'content': instance.content};

Map<String, dynamic> _$ChatbotRequestModelToJson(
  ChatbotRequestModel instance,
) => <String, dynamic>{
  'message': instance.message,
  'history': instance.history.map((e) => e.toJson()).toList(),
  'userRole': instance.userRole,
  'workspaceId': instance.workspaceId,
  'currentPath': instance.currentPath,
};

ChatbotResponseModel _$ChatbotResponseModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ChatbotResponseModel', json, ($checkedConvert) {
  final val = ChatbotResponseModel(
    reply: $checkedConvert('reply', (v) => v as String),
    suggestedQuestions: $checkedConvert(
      'suggestedQuestions',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as String).toList() ?? const [],
    ),
    serverTime: $checkedConvert('serverTime', (v) => v as String?),
    isFallback: $checkedConvert('isFallback', (v) => v as bool? ?? false),
  );
  return val;
});
