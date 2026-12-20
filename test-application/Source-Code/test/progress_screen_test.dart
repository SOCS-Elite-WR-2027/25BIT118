import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calloralang/models/progress_models.dart';
import 'package:calloralang/screens/progress_screen.dart';
import 'package:calloralang/services/progress_repository.dart';

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 300);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('progress dashboard filters phrases and resets records', (
    WidgetTester tester,
  ) async {
    final initial = UserProgress(
      completedTopicIds: {'introductions'},
      learnedPhraseIds: {'p_intro_1'},
      bookmarkedPhraseIds: {'p_intro_2'},
      topicNotes: {'introductions': 'Keep it natural.'},
      practiceHistory: [
        PracticeRecord(
          topicId: 'introductions',
          topicTitle: 'Answering & Introducing Yourself',
          correctCount: 2,
          totalCount: 3,
          completedAtIso: '2026-12-20T10:00:00.000Z',
        ),
      ],
      themeModeName: 'system',
    );
    final repository = ProgressRepository(
      store: InMemoryProgressStore(initial),
    );
    await repository.load();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProgressScreen(
            repository: repository,
            themeMode: ThemeMode.system,
            onThemeModeChanged: (_) {},
          ),
        ),
      ),
    );

    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Offline-First Progress Record'), findsOneWidget);
    expect(find.text('Completed Topics'), findsOneWidget);
    expect(find.text('Practice History'), findsOneWidget);
    expect(find.text('Study Notes'), findsOneWidget);

    expect(
      find.text('Good morning, you are speaking with Maya.'),
      findsOneWidget,
    );
    await _tapVisible(tester, find.text('Bookmarked (1)'));
    final bookmarkedChip = tester.widget<FilterChip>(
      find.ancestor(
        of: find.text('Bookmarked (1)'),
        matching: find.byType(FilterChip),
      ),
    );
    expect(bookmarkedChip.selected, isTrue);
    expect(find.text('How may I help you today?'), findsOneWidget);

    await _tapVisible(tester, find.text('Reset Learning Record'));
    expect(find.text('Reset learning record?'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(repository.state.completedTopicIds, isEmpty);
    expect(repository.state.bookmarkedPhraseIds, isEmpty);
    expect(repository.state.practiceHistory, isEmpty);
  });
}
