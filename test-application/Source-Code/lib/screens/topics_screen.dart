import 'package:material_ui/material_ui.dart';

import '../data/curriculum_data.dart';
import '../models/topic_models.dart';
import '../services/progress_repository.dart';
import '../widgets/topic_card.dart';

/// Topics browser with keyword search, category filters, and completion badges.
class TopicsScreen extends StatefulWidget {
  const TopicsScreen({
    super.key,
    required this.repository,
    required this.onOpenTopic,
  });

  final ProgressRepository repository;
  final ValueChanged<ConversationTopic> onOpenTopic;

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategoryId = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ConversationTopic> get _visibleTopics {
    final query = _searchController.text.trim().toLowerCase();
    return curriculumTopics.where((topic) {
      if (_selectedCategoryId.isNotEmpty &&
          topic.categoryId != _selectedCategoryId) {
        return false;
      }
      if (query.isEmpty) return true;
      final searchable = <String>[
        topic.title,
        topic.overview,
        topic.difficulty,
        categoryTitleFor(topic.categoryId),
        ...topic.keyPhrases.map((phrase) => phrase.phrase),
      ];
      return searchable.any((value) => value.toLowerCase().contains(query));
    }).toList(growable: false);
  }

  void _clearFilters() {
    _searchController.clear();
    _selectedCategoryId = '';
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final visibleTopics = _visibleTopics;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(
          'Telephone Conversation Topics',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Filter by category or search a phrase, then open a module for etiquette tips and an example call.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _searchController,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: 'Search topics, phrases, or difficulty',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _searchController.text.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    icon: const Icon(Icons.close_rounded),
                    onPressed: _clearFilters,
                  ),
          ),
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                selected: _selectedCategoryId.isEmpty,
                onSelected: (_) {
                  setState(() => _selectedCategoryId = '');
                },
                avatar: const Icon(Icons.grid_view_rounded, size: 16),
                label: const Text('All topics'),
              ),
              const SizedBox(width: 8),
              for (final category in topicCategories) ...[
                FilterChip(
                  selected: _selectedCategoryId == category.id,
                  onSelected: (selected) {
                    setState(() => _selectedCategoryId =
                        selected ? category.id : '');
                  },
                  avatar: Icon(
                    iconForCategory(category.categoryKey),
                    size: 16,
                  ),
                  label: Text(category.title),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${visibleTopics.length} ${visibleTopics.length == 1 ? 'module' : 'modules'}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            if (_selectedCategoryId.isNotEmpty ||
                _searchController.text.isNotEmpty)
              TextButton(
                onPressed: _clearFilters,
                child: const Text('Clear filters'),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (visibleTopics.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off_rounded,
                    size: 32,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'No topics match those filters.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  TextButton(
                    onPressed: _clearFilters,
                    child: const Text('Show all topics'),
                  ),
                ],
              ),
            ),
          )
        else
          ListenableBuilder(
            listenable: widget.repository,
            builder: (context, _) {
              return Column(
                children: [
                  for (final topic in visibleTopics) ...[
                    TopicCard(
                      topic: topic,
                      category: categoryForTopic(topic),
                      isCompleted: widget.repository.state
                          .isTopicCompleted(topic.id),
                      onTap: () => widget.onOpenTopic(topic),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              );
            },
          ),
      ],
    );
  }
}
