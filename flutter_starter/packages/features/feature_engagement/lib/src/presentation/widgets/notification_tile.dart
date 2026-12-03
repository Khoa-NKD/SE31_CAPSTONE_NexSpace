import 'package:feature_engagement/src/domain/entities/notification.dart';
import 'package:feature_engagement/src/domain/utils/engagement_helpers.dart';
import 'package:flutter/material.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.item, required this.onTap});

  final UserNotification item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      color: item.read ? null : colors.primaryContainer.withAlpha(70),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: item.read
              ? colors.surfaceContainerHighest
              : colors.primaryContainer,
          child: Icon(
            item.read ? Icons.notifications_none : Icons.notifications_active,
            color: item.read ? colors.onSurfaceVariant : colors.primary,
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                item.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: item.read ? FontWeight.w500 : FontWeight.bold,
                ),
              ),
            ),
            if (!item.read)
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: colors.primary,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.content),
              const SizedBox(height: 4),
              Text(
                '${notificationTypeLabel(item.type)}${item.createdAt != null ? ' • ${item.createdAt}' : ''}',
                style: theme.textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
