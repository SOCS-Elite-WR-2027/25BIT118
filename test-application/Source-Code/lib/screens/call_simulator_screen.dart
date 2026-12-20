import 'package:material_ui/material_ui.dart';

import '../models/progress_models.dart';
import '../models/topic_models.dart';
import '../services/progress_repository.dart';
import '../theme/app_theme.dart';

/// Interactive turn-by-turn telephone call practice.
class CallSimulatorScreen extends StatefulWidget {
  const CallSimulatorScreen({
    super.key,
    required this.repository,
    required this.topic,
  });

  final ProgressRepository repository;
  final ConversationTopic topic;

  @override
  State<CallSimulatorScreen> createState() => _CallSimulatorScreenState();
}

class _CallSimulatorScreenState extends State<CallSimulatorScreen> {
  int _promptIndex = 0;
  int? _selectedIndex;
  int _correctCount = 0;
  bool _finished = false;
  bool _recordSaved = false;

  PracticePrompt get _prompt => widget.topic.practicePrompts[_promptIndex];

  bool get _answered => _selectedIndex != null;

  bool get _isCorrect => _selectedIndex == _prompt.correctIndex;

  void _selectAnswer(int index) {
    if (_answered) return;
    setState(() {
      _selectedIndex = index;
      if (index == _prompt.correctIndex) _correctCount++;
    });
  }

  void _nextPrompt() {
    if (!_answered) return;
    if (_promptIndex + 1 < widget.topic.practicePrompts.length) {
      setState(() {
        _promptIndex++;
        _selectedIndex = null;
      });
      return;
    }
    _finishCall();
  }

  void _finishCall() {
    if (_recordSaved) return;
    _recordSaved = true;
    final total = widget.topic.practicePrompts.length;
    widget.repository.savePracticeResult(
      PracticeRecord(
        topicId: widget.topic.id,
        topicTitle: widget.topic.title,
        correctCount: _correctCount,
        totalCount: total,
        completedAtIso: DateTime.now().toUtc().toIso8601String(),
      ),
      widget.topic.id,
    );
    setState(() => _finished = true);
  }

  void _restart() {
    setState(() {
      _promptIndex = 0;
      _selectedIndex = null;
      _correctCount = 0;
      _finished = false;
      _recordSaved = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final total = widget.topic.practicePrompts.length;
    final progressValue =
        (_promptIndex + (_answered ? 1 : 0)) / (total == 0 ? 1 : total);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Call Simulator'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: _finished ? 1 : progressValue,
            minHeight: 4,
          ),
        ),
      ),
      body: _finished
          ? _ResultView(
              topic: widget.topic,
              correctCount: _correctCount,
              totalCount: total,
              onRestart: _restart,
              onExit: () => Navigator.of(context).pop(),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.topic.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Prompt ${_promptIndex + 1} of $total',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: colorScheme.primaryContainer,
                              foregroundColor: colorScheme.onPrimaryContainer,
                              child: const Icon(Icons.record_voice_over_rounded),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'CALLER',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _prompt.callerLine,
                          style: theme.textTheme.titleMedium?.copyWith(
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Chip(
                          avatar: const Icon(Icons.lightbulb_outline_rounded,
                              size: 16),
                          label: Text(_prompt.contextHint),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Choose your reply',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                for (var index = 0; index < _prompt.options.length; index++) ...[
                  _AnswerOption(
                    text: _prompt.options[index],
                    index: index,
                    answered: _answered,
                    isCorrect: index == _prompt.correctIndex,
                    isSelected: _selectedIndex == index,
                    onTap: () => _selectAnswer(index),
                  ),
                  const SizedBox(height: 10),
                ],
                if (_answered) ...[
                  const SizedBox(height: 6),
                  _FeedbackCard(
                    isCorrect: _isCorrect,
                    explanation: _prompt.explanation,
                    correctAnswer: _prompt.correctAnswer,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _nextPrompt,
                      icon: Icon(
                        _promptIndex + 1 == total
                            ? Icons.flag_rounded
                            : Icons.arrow_forward_rounded,
                        size: 18,
                      ),
                      label: Text(
                        _promptIndex + 1 == total
                            ? 'Finish Call'
                            : 'Next Prompt',
                      ),
                    ),
                  ),
                ],
               ],
              ),
            ),
    );
  }
}

class _AnswerOption extends StatelessWidget {
  const _AnswerOption({
    required this.text,
    required this.index,
    required this.answered,
    required this.isCorrect,
    required this.isSelected,
    required this.onTap,
  });

  final String text;
  final int index;
  final bool answered;
  final bool isCorrect;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final semanticColors = context.semanticColors;
    final showCorrect = answered && isCorrect;
    final showWrong = answered && isSelected && !isCorrect;

    Color? background;
    Color? foreground;
    IconData icon = Icons.radio_button_unchecked_rounded;
    if (showCorrect) {
      background = semanticColors.successContainer;
      foreground = semanticColors.success;
      icon = Icons.check_circle_rounded;
    } else if (showWrong) {
      background = colorScheme.errorContainer;
      foreground = colorScheme.onErrorContainer;
      icon = Icons.cancel_rounded;
    } else if (isSelected) {
      background = colorScheme.primaryContainer;
      foreground = colorScheme.onPrimaryContainer;
      icon = Icons.radio_button_checked_rounded;
    }

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: answered ? null : onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.35),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({
    required this.isCorrect,
    required this.explanation,
    required this.correctAnswer,
  });

  final bool isCorrect;
  final String explanation;
  final String correctAnswer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final semanticColors = context.semanticColors;
    final background = isCorrect
        ? semanticColors.successContainer
        : colorScheme.errorContainer;
    final foreground = isCorrect
        ? semanticColors.success
        : colorScheme.onErrorContainer;

    return Card(
      color: background,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isCorrect
                      ? Icons.check_circle_rounded
                      : Icons.info_outline_rounded,
                  color: foreground,
                ),
                const SizedBox(width: 8),
                Text(
                  isCorrect ? 'Well chosen' : 'Better reply',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              explanation,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
            ),
            if (!isCorrect) ...[
              const SizedBox(height: 8),
              Text(
                'Best answer: $correctAnswer',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({
    required this.topic,
    required this.correctCount,
    required this.totalCount,
    required this.onRestart,
    required this.onExit,
  });

  final ConversationTopic topic;
  final int correctCount;
  final int totalCount;
  final VoidCallback onRestart;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final semanticColors = context.semanticColors;
    final score = totalCount == 0 ? 0.0 : correctCount / totalCount;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: semanticColors.successContainer,
                  foregroundColor: semanticColors.success,
                  child: const Icon(Icons.task_alt_rounded, size: 34),
                ),
                const SizedBox(height: 16),
                Text(
                  'Call Complete',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  topic.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  '${(score * 100).round()}%',
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$correctCount of $totalCount replies correct',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),
                Chip(
                  avatar: const Icon(Icons.offline_pin_rounded, size: 16),
                  label: const Text('Score saved offline · topic marked complete'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: onRestart,
            icon: const Icon(Icons.replay_rounded, size: 18),
            label: const Text('Practice Again'),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onExit,
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: const Text('Back to Practice'),
          ),
        ),
      ],
    );
  }
}
