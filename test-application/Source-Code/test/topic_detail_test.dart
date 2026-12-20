import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calloralang/data/curriculum_data.dart';
import 'package:calloralang/screens/topic_detail_screen.dart';
import 'package:calloralang/services/progress_repository.dart';

Finder _mainScrollable() {
  return find.byWidgetPredicate(
    (widget) => widget is Scrollable && widget.restorationId != 'editable',
  );
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    300,
    scrollable: _mainScrollable(),
  );
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('phrase toggles and notes persist through the repository', (
    WidgetTester tester,
  ) async {
    final repository = ProgressRepository(store: InMemoryProgressStore());
    await repository.load();
    final topic = findTopicById('introductions')!;

    await tester.pumpWidget(
      MaterialApp(
        home: TopicDetailScreen(repository: repository, topic: topic),
      ),
    );

    expect(find.text('Interactive Phrase Bank'), findsOneWidget);
    expect(find.text('Personal Study Notes'), findsOneWidget);

    expect(find.byKey(const ValueKey('p_intro_1_learned')), findsOneWidget);
    await _tapVisible(
      tester,
      find.byKey(const ValueKey('p_intro_1_learned')),
    );
    expect(repository.state.isPhraseLearned('p_intro_1'), isTrue);

    await _tapVisible(
      tester,
      find.byKey(const ValueKey('p_intro_1_bookmarked')),
    );
    expect(repository.state.isPhraseBookmarked('p_intro_1'), isTrue);

    final noteField = find.byType(TextField);
    await tester.scrollUntilVisible(
      noteField,
      300,
      scrollable: _mainScrollable(),
    );
    await tester.enterText(noteField, 'Ask one question at a time.');
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(noteField).controller!.text,
      'Ask one question at a time.',
    );
    expect(repository.state.noteFor('introductions'), '');
    final saveButton = find.byKey(const ValueKey('save_note_button'));
    expect(tester.widget<FilledButton>(saveButton).enabled, isTrue);
    await _tapVisible(tester, saveButton);
    expect(
      repository.state.noteFor('introductions'),
      'Ask one question at a time.',
    );
  });
}
