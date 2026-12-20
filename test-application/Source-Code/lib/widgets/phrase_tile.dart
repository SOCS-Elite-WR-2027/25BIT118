import 'package:material_ui/material_ui.dart';

import '../models/topic_models.dart';

class PhraseTile extends StatelessWidget {
  const PhraseTile({
    super.key,
    required this.phrase,
    required this.isLearned,
    required this.isBookmarked,
    required this.onToggleLearned,
    required this.onToggleBookmarked,
  });

  final PhraseItem phrase;
  final bool isLearned;
  final bool isBookmarked;
  final VoidCallback onToggleLearned;
  final VoidCallback onToggleBookmarked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      color: isLearned
          ? colorScheme.primaryContainer.withValues(alpha: 0.35)
          : null,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    phrase.phrase,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                ),
                Chip(
                  visualDensity: VisualDensity.compact,
                  label: Text(phrase.politenessLevel.label),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              phrase.meaning,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 4),
            Text(
              phrase.usageContext,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  key: ValueKey('${phrase.id}_learned'),
                  onPressed: onToggleLearned,
                  icon: Icon(
                    isLearned
                        ? Icons.check_circle_rounded
                        : Icons.check_circle_outline_rounded,
                    size: 18,
                  ),
                  label: Text(isLearned ? 'Learned' : 'Mark learned'),
                  style: TextButton.styleFrom(
                    foregroundColor: isLearned
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 4),
                TextButton.icon(
                  key: ValueKey('${phrase.id}_bookmarked'),
                  onPressed: onToggleBookmarked,
                  icon: Icon(
                    isBookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    size: 18,
                  ),
                  label: Text(isBookmarked ? 'Saved' : 'Bookmark'),
                  style: TextButton.styleFrom(
                    foregroundColor: isBookmarked
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
