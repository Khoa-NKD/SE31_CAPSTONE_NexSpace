import 'package:feature_engagement/src/domain/entities/chatbot.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chatbot_models.g.dart';

@JsonSerializable(createFactory: false)
class ChatbotMessageItemModel {
  const ChatbotMessageItemModel({required this.role, required this.content});

  Map<String, dynamic> toJson() => _$ChatbotMessageItemModelToJson(this);

  final String role;
  final String content;
}

@JsonSerializable(createFactory: false)
class ChatbotRequestModel {
  const ChatbotRequestModel({
    required this.message,
    this.history = const [],
    this.userRole = 'CUSTOMER',
    this.workspaceId,
    this.currentPath,
  });

  Map<String, dynamic> toJson() => _$ChatbotRequestModelToJson(this);

  final String message;
  final List<ChatbotMessageItemModel> history;
  final String userRole;
  final int? workspaceId;
  final String? currentPath;
}

@JsonSerializable(createToJson: false)
class ChatbotResponseModel {
  const ChatbotResponseModel({
    required this.reply,
    this.suggestedQuestions = const [],
    this.serverTime,
    this.isFallback = false,
  });

  factory ChatbotResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ChatbotResponseModelFromJson(json);

  final String reply;
  final List<String> suggestedQuestions;
  final String? serverTime;
  final bool isFallback;

  NexBotReply toEntity() => NexBotReply(
    reply: reply,
    suggestedQuestions: suggestedQuestions,
    serverTime: serverTime,
    isFallback: isFallback,
  );
}
