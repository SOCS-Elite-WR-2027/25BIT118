import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../data/curriculum_data.dart';
import '../models/topic_models.dart';
import '../services/progress_repository.dart';
import 'call_simulator_screen.dart';
import 'home_screen.dart';
import 'practice_screen.dart';
import 'progress_screen.dart';
import 'topic_detail_screen.dart';
import 'topics_screen.dart';

/// Main 4-tab Material 3 navigation shell for CalloraLang.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.repository,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ProgressRepository repository;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = _initialTabIndex();
  final String? _pendingTopicId = _initialTopicId();
  final String? _pendingSimulatorTopicId = _initialSimulatorTopicId();

  @override
  void initState() {
    super.initState();
    final simulatorTopicId = _pendingSimulatorTopicId ?? _pendingTopicId;
    if (simulatorTopicId == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final topic = findTopicById(simulatorTopicId);
      if (topic == null) return;
      if (_pendingSimulatorTopicId != null) {
        _openSimulator(topic);
      } else {
        _openTopic(topic);
      }
    });
  }

  static int _initialTabIndex() {
    if (!kIsWeb) return 0;
    return switch (Uri.base.queryParameters['tab']) {
      'topics' => 1,
      'practice' => 2,
      'progress' => 3,
      _ => 0,
    };
  }

  static String? _initialTopicId() {
    if (!kIsWeb) return null;
    final topicId = Uri.base.queryParameters['topic'] ?? '';
    return topicId.isEmpty ? null : topicId;
  }

  static String? _initialSimulatorTopicId() {
    if (!kIsWeb) return null;
    final topicId = Uri.base.queryParameters['sim'] ?? '';
    return topicId.isEmpty ? null : topicId;
  }

  Future<void> _openSimulator(ConversationTopic topic) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CallSimulatorScreen(
          repository: widget.repository,
          topic: topic,
        ),
      ),
    );
  }

  void _selectTab(int index) {
    if (_selectedIndex == index) return;
    setState(() => _selectedIndex = index);
  }

  Future<void> _openTopic(ConversationTopic topic) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TopicDetailScreen(
          repository: widget.repository,
          topic: topic,
        ),
      ),
    );
  }

  void _toggleLightDark() {
    final platformDark =
        MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    final currentlyDark = widget.themeMode == ThemeMode.dark ||
        (widget.themeMode == ThemeMode.system && platformDark);
    widget.onThemeModeChanged(
      currentlyDark ? ThemeMode.light : ThemeMode.dark,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.repository,
      builder: (context, _) {
        final colorScheme = Theme.of(context).colorScheme;
        final platformDark =
            MediaQuery.platformBrightnessOf(context) == Brightness.dark;
        final isDark = widget.themeMode == ThemeMode.dark ||
            (widget.themeMode == ThemeMode.system && platformDark);

        const titles = ['CalloraLang', 'Topics', 'Practice', 'Progress'];

        final screens = [
          HomeScreen(
            repository: widget.repository,
            onExploreTopics: () => _selectTab(1),
            onStartPractice: () => _selectTab(2),
            onOpenTopic: _openTopic,
          ),
          TopicsScreen(
            repository: widget.repository,
            onOpenTopic: _openTopic,
          ),
          PracticeScreen(repository: widget.repository),
          ProgressScreen(
            repository: widget.repository,
            themeMode: widget.themeMode,
            onThemeModeChanged: widget.onThemeModeChanged,
          ),
        ];

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.phone_in_talk_rounded,
                    size: 19,
                    color: colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(width: 10),
                Text(titles[_selectedIndex]),
              ],
            ),
            actions: [
              IconButton(
                tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
                onPressed: _toggleLightDark,
                icon: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                ),
              ),
              const SizedBox(width: 4),
            ],
          ),
          body: IndexedStack(
            index: _selectedIndex,
            children: screens,
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _selectTab,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book_rounded),
                label: 'Topics',
              ),
              NavigationDestination(
                icon: Icon(Icons.phone_in_talk_outlined),
                selectedIcon: Icon(Icons.phone_in_talk_rounded),
                label: 'Practice',
              ),
              NavigationDestination(
                icon: Icon(Icons.insights_outlined),
                selectedIcon: Icon(Icons.insights_rounded),
                label: 'Progress',
              ),
            ],
          ),
        );
      },
    );
  }
}
