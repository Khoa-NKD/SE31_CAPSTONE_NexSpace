class NexBotHistoryItem {
  const NexBotHistoryItem({required this.role, required this.content});

  final String role;
  final String content;
}

class NexBotReply {
  const NexBotReply({
    required this.reply,
    this.suggestedQuestions = const [],
    this.serverTime,
    this.isFallback = false,
  });

  final String reply;
  final List<String> suggestedQuestions;
  final String? serverTime;
  final bool isFallback;
}
