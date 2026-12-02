import 'package:app/src/config/app_strings.dart';
import 'package:app/src/utils/time_ago.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

/// One ranked row of the story list.
class StoryTile extends StatelessWidget {
  const StoryTile({
    super.key,
    required this.rank,
    required this.story,
    required this.now,
    required this.onTap,
  });

  final int rank;
  final Story story;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final domain = story.domain;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 36,
              child: Text(
                '$rank',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    story.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (domain != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      domain,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 6),
                  Text(
                    _metaLine(),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _metaLine() {
    final author = story.author.isEmpty
        ? AppStrings.unknownAuthor
        : story.author;
    return [
      AppStrings.points(story.score),
      author,
      timeAgo(story.publishedAt, now: now),
      AppStrings.comments(story.commentCount),
    ].join(' · ');
  }
}
