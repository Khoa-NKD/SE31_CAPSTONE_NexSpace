import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:flutter/material.dart';

class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  final BookingConversation conversation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final title =
        conversation.workspaceName ?? conversation.organizerName ?? 'Hỗ trợ';
    final code = conversation.bookingCode != null
        ? ' • #${conversation.bookingCode}'
        : '';

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: colors.primaryContainer,
          child: const Icon(Icons.forum_outlined),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                '$title$code',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall,
              ),
            ),
            if (conversation.unreadCount > 0)
              Badge.count(count: conversation.unreadCount),
          ],
        ),
        subtitle: Text(
          conversation.lastMessagePreview ??
              'Chạm để nhắn tin với chủ không gian',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
