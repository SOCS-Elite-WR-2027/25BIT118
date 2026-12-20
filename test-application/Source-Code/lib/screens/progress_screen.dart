import 'package:material_ui/material_ui.dart';

import '../data/curriculum_data.dart';
import '../models/topic_models.dart';
import '../services/progress_repository.dart';
import '../widgets/stat_summary_card.dart';

enum ProgressPhraseFilter { learned, bookmarked }

/// Offline progress dashboard with theme settings and a reset workflow.
class ProgressScreen extends StatefulWidget {
  const ProgressScreen({
    super.key,
    required this.repository,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ProgressRepository repository;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  ProgressPhraseFilter _phraseFilter = ProgressPhraseFilter.learned;

  List<PhraseItem> _filteredPhrases(
    Set<String> learnedIds,
    Set<String> bookmarkedIds,
  ) {
    final ids = _phraseFilter == ProgressPhraseFilter.learned
        ? learnedIds
        : bookmarkedIds;
    return ids.map(findPhraseById).whereType<PhraseItem>().toList();
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset learning record?'),
        content: const Text(
          'This clears completed topics, learned and bookmarked phrases, notes, and practice history from this device. Theme settings stay unchanged.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) await widget.repository.resetLearnerData();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.repository,
      builder: (context, _) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        final progress = widget.repository.state;
        final phrases = _filteredPhrases(
          progress.learnedPhraseIds,
          progress.bookmarkedPhraseIds,
        );
        final completedTopics = progress.completedTopicIds
            .map(findTopicById)
            .whereType<ConversationTopic>()
            .toList();
        final notes = progress.topicNotes.entries.toList();

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            _DashboardCard(
              title: 'Appearance',
              subtitle:
                  'Switch between light, dark, and system Material 3 themes.',
              icon: Icons.palette_outlined,
              child: SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text('System'),
                    icon: Icon(Icons.brightness_auto_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text('Light'),
                    icon: Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text('Dark'),
                    icon: Icon(Icons.dark_mode_outlined),
                  ),
                ],
                selected: {widget.themeMode},
                onSelectionChanged: (selection) {
                  widget.onThemeModeChanged(selection.first);
                },
              ),
            ),
            const SizedBox(height: 14),
            _DashboardCard(
              title: 'Offline-First Progress Record',
              subtitle:
                  'Everything below is stored locally on this device. No login and no network connection are required.',
              icon: Icons.offline_pin_outlined,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: StatSummaryCard(
                    icon: Icons.task_alt_rounded,
                    label: 'Topics',
                    value: '${progress.completedTopicsCount}',
                    caption: 'of ${curriculumTopics.length}',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatSummaryCard(
                    icon: Icons.forum_outlined,
                    label: 'Phrases',
                    value: '${progress.learnedPhrasesCount}',
                    caption: 'learned',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatSummaryCard(
                    icon: Icons.bookmark_outline_rounded,
                    label: 'Saved',
                    value: '${progress.bookmarkedPhrasesCount}',
                    caption: 'bookmarks',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              'Completed Topics',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            if (completedTopics.isEmpty)
              _EmptyState(
                icon: Icons.task_alt_outlined,
                message:
                    'Mark a topic complete or finish a practice call to see it here.',
              )
            else
              for (final topic in completedTopics) ...[
                Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.primaryContainer,
                      foregroundColor: colorScheme.onPrimaryContainer,
                      child: const Icon(Icons.check_circle_outline_rounded),
                    ),
                    title: Text(
                      topic.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(categoryTitleFor(topic.categoryId)),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            const SizedBox(height: 12),
            Text(
              'Phrase Bank',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                FilterChip(
                  selected: _phraseFilter == ProgressPhraseFilter.learned,
                  onSelected: (_) => setState(() =>
                      _phraseFilter = ProgressPhraseFilter.learned),
                  label: Text(
                    'Learned (${progress.learnedPhrasesCount})',
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  selected: _phraseFilter == ProgressPhraseFilter.bookmarked,
                  onSelected: (_) => setState(() =>
                      _phraseFilter = ProgressPhraseFilter.bookmarked),
                  label: Text(
                    'Bookmarked (${progress.bookmarkedPhrasesCount})',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (phrases.isEmpty)
              _EmptyState(
                icon: Icons.forum_outlined,
                message: _phraseFilter == ProgressPhraseFilter.learned
                    ? 'Open a topic and mark a phrase as learned to build your phrase bank.'
                    : 'Bookmark helpful expressions from any topic to review them here.',
              )
            else
              for (final phrase in phrases) ...[
                Card(
                  child: ListTile(
                    title: Text(
                      phrase.phrase,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${findTopicById(phrase.topicId)?.title ?? 'Topic'} · ${phrase.meaning}',
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            const SizedBox(height: 12),
            Text(
              'Practice History',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            if (progress.practiceHistory.isEmpty)
              _EmptyState(
                icon: Icons.history_toggle_off_outlined,
                message: 'Finish a call simulator session to save your first score.',
              )
            else
              for (final record in progress.practiceHistory) ...[
                Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.secondaryContainer,
                      foregroundColor: colorScheme.onSecondaryContainer,
                      child: Text('${(record.score * 100).round()}'),
                    ),
                    title: Text(
                      record.topicTitle,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${record.correctCount}/${record.totalCount} correct · ${_formatDate(record.completedAtIso)}',
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            const SizedBox(height: 12),
            Text(
              'Study Notes',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            if (notes.isEmpty)
              _EmptyState(
                icon: Icons.note_add_outlined,
                message: 'Personal notes saved in topic details will appear here.',
              )
            else
              for (final entry in notes) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          findTopicById(entry.key)?.title ?? entry.key,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(entry.value),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () => _confirmReset(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: colorScheme.error,
                side: BorderSide(color: colorScheme.error),
              ),
              icon: const Icon(Icons.restore_rounded, size: 18),
              label: const Text('Reset Learning Record'),
            ),
            ],
          ),
        );
      },
    );
  }

  static String _formatDate(String iso) {
    final date = DateTime.tryParse(iso)?.toLocal();
    if (date == null) return iso;
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '${date.day}/${date.month}/${date.year} $hour:$minute';
  }
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.child,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: colorScheme.primaryContainer,
                  foregroundColor: colorScheme.onPrimaryContainer,
                  child: Icon(icon),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (child != null) ...[
              const SizedBox(height: 14),
              SizedBox(width: double.infinity, child: child),
            ],
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Icon(icon, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: colorScheme.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
