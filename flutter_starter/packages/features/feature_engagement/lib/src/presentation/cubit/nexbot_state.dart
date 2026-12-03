import 'package:freezed_annotation/freezed_annotation.dart';

part 'nexbot_state.freezed.dart';

class NexBotChatEntry {
  const NexBotChatEntry({
    required this.id,
    required this.isUser,
    required this.content,
    this.suggestedQuestions = const [],
    this.isFallback = false,
  });

  final String id;
  final bool isUser;
  final String content;
  final List<String> suggestedQuestions;
  final bool isFallback;
}

@freezed
abstract class NexBotState with _$NexBotState {
  const factory NexBotState({
    @Default([]) List<NexBotChatEntry> messages,
    @Default(false) bool isThinking,
    int? workspaceId,
    String? currentPath,
    String? errorMessage,
  }) = _NexBotState;
}
