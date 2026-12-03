import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:flutter/material.dart';

class WorkspaceReviewsSection extends StatelessWidget {
  const WorkspaceReviewsSection({
    super.key,
    required this.summary,
    required this.onToggleHelpful,
  });

  final WorkspaceReviewsSummary? summary;
  final ValueChanged<int> onToggleHelpful;

  @override
  Widget build(BuildContext context) {
    if (summary == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Đánh giá từ khách hàng', style: theme.textTheme.titleMedium),
            const Spacer(),
            const Icon(Icons.star, color: Colors.amber, size: 18),
            const SizedBox(width: 4),
            Text(
              '${summary!.averageRating.toStringAsFixed(1)} (${summary!.totalReviews})',
              style: theme.textTheme.titleSmall,
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (summary!.reviews.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Chưa có đánh giá nào cho không gian này.'),
            ),
          )
        else
          ...summary!.reviews
              .take(10)
              .map(
                (review) => _ReviewCard(
                  review: review,
                  onToggleHelpful: () => onToggleHelpful(review.id),
                ),
              ),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review, required this.onToggleHelpful});

  final WorkspaceReviewItem review;
  final VoidCallback onToggleHelpful;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  child: Text(
                    review.authorName.isNotEmpty
                        ? review.authorName.substring(0, 1).toUpperCase()
                        : 'U',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    review.authorName,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 2),
                Text('${review.rating}'),
              ],
            ),
            if (review.content != null && review.content!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(review.content!),
            ],
            if (review.organizerReply != null &&
                review.organizerReply!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Phản hồi từ chủ không gian: ${review.organizerReply!}',
                ),
              ),
            ],
            const SizedBox(height: 6),
            TextButton.icon(
              onPressed: onToggleHelpful,
              icon: Icon(
                review.userHasReacted
                    ? Icons.thumb_up
                    : Icons.thumb_up_outlined,
                size: 16,
              ),
              label: Text('Hữu ích (${review.helpfulCount})'),
            ),
          ],
        ),
      ),
    );
  }
}
