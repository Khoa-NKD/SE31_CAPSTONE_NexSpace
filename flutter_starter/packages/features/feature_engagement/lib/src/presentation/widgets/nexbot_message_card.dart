import 'package:feature_engagement/src/presentation/cubit/nexbot_state.dart';
import 'package:flutter/material.dart';

class NexBotMessageCard extends StatelessWidget {
  const NexBotMessageCard({
    super.key,
    required this.entry,
    required this.onTapSuggestion,
  });

  final NexBotChatEntry entry;
  final ValueChanged<String> onTapSuggestion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Align(
      alignment: entry.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.84,
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: entry.isUser
                ? colors.primaryContainer
                : colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    entry.isUser ? Icons.person : Icons.smart_toy_outlined,
                    size: 14,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    entry.isUser ? 'Bạn' : 'NexBot AI',
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(entry.content, style: theme.textTheme.bodyMedium),
              if (entry.suggestedQuestions.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: entry.suggestedQuestions
                      .map(
                        (q) => ActionChip(
                          label: Text(q, style: theme.textTheme.labelSmall),
                          onPressed: () => onTapSuggestion(q),
                        ),
                      )
                      .toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
