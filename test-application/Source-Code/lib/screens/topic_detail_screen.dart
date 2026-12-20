import 'package:material_ui/material_ui.dart';

import '../data/curriculum_data.dart';
import '../models/topic_models.dart';
import '../services/progress_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/phrase_tile.dart';

/// Topic guidance, example dialogue, phrase bank, and notes.
class TopicDetailScreen extends StatefulWidget {
  const TopicDetailScreen({
    super.key,
    required this.repository,
    required this.topic,
  });

  final ProgressRepository repository;
  final ConversationTopic topic;

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(
      text: widget.repository.state.noteFor(widget.topic.id),
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  bool get _hasUnsavedChanges =>
      _noteController.text.trim() !=
      widget.repository.state.noteFor(widget.topic.id).trim();

  void _saveNote() {
    widget.repository.saveTopicNote(widget.topic.id, _noteController.text);
  }

  void _clearNote() {
    _noteController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.repository,
      builder: (context, _) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        final semanticColors = context.semanticColors;
        final progress = widget.repository.state;
        final isCompleted = progress.isTopicCompleted(widget.topic.id);
        final category = categoryForTopic(widget.topic);
        final savedNote = progress.noteFor(widget.topic.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.topic.title),
            actions: [
              IconButton(
                tooltip: isCompleted
                    ? 'Mark as not completed'
                    : 'Mark topic complete',
                icon: Icon(
                  isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.check_circle_outline_rounded,
                ),
                onPressed: () =>
                    widget.repository.toggleTopicCompleted(widget.topic.id),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Chip(
                            visualDensity: VisualDensity.compact,
                            label: Text(
                              category?.title ?? 'Telephone Practice',
                            ),
                          ),
                          Chip(
                            visualDensity: VisualDensity.compact,
                            label: Text(widget.topic.difficulty),
                          ),
                          if (isCompleted)
                            Chip(
                              visualDensity: VisualDensity.compact,
                              avatar: const Icon(Icons.task_alt_rounded,
                                  size: 15),
                              label: const Text('Completed'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.topic.overview,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () => widget.repository
                              .toggleTopicCompleted(widget.topic.id),
                          icon: Icon(
                            isCompleted
                                ? Icons.undo_rounded
                                : Icons.task_alt_rounded,
                            size: 18,
                          ),
                          label: Text(
                            isCompleted
                                ? 'Mark as not completed'
                                : 'Mark topic complete',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Etiquette Guidance',
                subtitle: 'Small habits that make every phone call clearer.',
                children: [
                  for (final tip in widget.topic.guidanceTips) ...[
                    _GuidanceRow(text: tip),
                    if (tip != widget.topic.guidanceTips.last)
                      const SizedBox(height: 12),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Example Call',
                subtitle:
                    'Read the exchange and notice the coaching note under each turn.',
                children: [
                  for (final turn in widget.topic.exampleDialogue) ...[
                    _DialogueBubble(
                      speaker: turn.speaker,
                      text: turn.text,
                      coachingNote: turn.coachingNote,
                      bubbleColor: turn.speaker == 'Caller'
                          ? semanticColors.callerBubble
                          : semanticColors.learnerBubble,
                    ),
                    if (turn != widget.topic.exampleDialogue.last)
                      const SizedBox(height: 14),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Interactive Phrase Bank',
                subtitle:
                    'Mark phrases as learned or bookmark them for later review.',
                children: [
                  for (final phrase in widget.topic.keyPhrases) ...[
                    PhraseTile(
                      key: ValueKey(phrase.id),
                      phrase: phrase,
                      isLearned: progress.isPhraseLearned(phrase.id),
                      isBookmarked: progress.isPhraseBookmarked(phrase.id),
                      onToggleLearned: () =>
                          widget.repository.togglePhraseLearned(phrase.id),
                      onToggleBookmarked: () =>
                          widget.repository.togglePhraseBookmarked(phrase.id),
                    ),
                    if (phrase != widget.topic.keyPhrases.last)
                      const SizedBox(height: 10),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Personal Study Notes',
                subtitle: 'Saved offline with the rest of your progress.',
                children: [
                  TextField(
                    controller: _noteController,
                    maxLines: 5,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText:
                          'Write what you want to remember from this topic...',
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      if (savedNote.isNotEmpty)
                        Icon(
                          Icons.cloud_off_rounded,
                          size: 16,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      if (savedNote.isNotEmpty) const SizedBox(width: 6),
                      if (savedNote.isNotEmpty)
                        Text(
                          'Saved on this device',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      const Spacer(),
                      TextButton(
                        onPressed:
                            _noteController.text.isEmpty ? null : _clearNote,
                        child: const Text('Clear'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        key: const ValueKey('save_note_button'),
                        onPressed: _hasUnsavedChanges ? _saveNote : null,
                        icon: const Icon(Icons.save_outlined, size: 18),
                        label: const Text('Save Note'),
                      ),
                    ],
                  ),
                ],
              ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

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
            const SizedBox(height: 14),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _GuidanceRow extends StatelessWidget {
  const _GuidanceRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.check_circle_outline_rounded,
          size: 20,
          color: colorScheme.primary,
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(text)),
      ],
    );
  }
}

class _DialogueBubble extends StatelessWidget {
  const _DialogueBubble({
    required this.speaker,
    required this.text,
    required this.coachingNote,
    required this.bubbleColor,
  });

  final String speaker;
  final String text;
  final String coachingNote;
  final Color bubbleColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          speaker.toUpperCase(),
          style: theme.textTheme.labelSmall?.copyWith(
            color: colorScheme.primary,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.7,
          ),
        ),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: bubbleColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
          ),
        ),
        const SizedBox(height: 5),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.lightbulb_outline_rounded,
              size: 15,
              color: colorScheme.tertiary,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                coachingNote,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
