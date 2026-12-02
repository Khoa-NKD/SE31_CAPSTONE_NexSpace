import 'package:app/src/config/app_strings.dart';
import 'package:app/src/utils/time_ago.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

class StoryDetailScreen extends StatelessWidget {
  const StoryDetailScreen({super.key, required this.story});

  final Story story;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final author = story.author.isEmpty
        ? AppStrings.unknownAuthor
        : story.author;
    final url = story.url;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.storyTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(story.title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(label: Text(AppStrings.points(story.score))),
              Chip(label: Text(AppStrings.comments(story.commentCount))),
              Chip(label: Text(author)),
              Chip(
                label: Text(timeAgo(story.publishedAt, now: DateTime.now())),
              ),
            ],
          ),
          const SizedBox(height: 24),
          if (url != null)
            _LinkCard(label: AppStrings.articleLink, uri: url)
          else
            Text(AppStrings.textPost, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 12),
          _LinkCard(label: AppStrings.discussionLink, uri: story.discussionUrl),
        ],
      ),
    );
  }
}

class _LinkCard extends StatelessWidget {
  const _LinkCard({required this.label, required this.uri});

  final String label;
  final Uri uri;

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: uri.toString()));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(AppStrings.linkCopied)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card.outlined(
      child: ListTile(
        title: Text(label, style: theme.textTheme.labelLarge),
        subtitle: SelectableText(uri.toString()),
        trailing: IconButton(
          tooltip: AppStrings.copyLink,
          icon: const Icon(Icons.copy_rounded),
          onPressed: () => _copy(context),
        ),
      ),
    );
  }
}
