import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calloralang/data/curriculum_data.dart';
import 'package:calloralang/screens/call_simulator_screen.dart';
import 'package:calloralang/services/progress_repository.dart';

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 300);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('call simulator saves score and marks topic complete', (
    WidgetTester tester,
  ) async {
    final repository = ProgressRepository(store: InMemoryProgressStore());
    await repository.load();
    final topic = findTopicById('introductions')!;

    await tester.pumpWidget(
      MaterialApp(
        home: CallSimulatorScreen(repository: repository, topic: topic),
      ),
    );

    for (var index = 0; index < topic.practicePrompts.length; index++) {
      final prompt = topic.practicePrompts[index];
      expect(find.text(prompt.callerLine), findsOneWidget);
      await _tapVisible(tester, find.text(prompt.correctAnswer));
      expect(find.text('Well chosen'), findsOneWidget);

      final buttonLabel = index == topic.practicePrompts.length - 1
          ? 'Finish Call'
          : 'Next Prompt';
      await _tapVisible(tester, find.text(buttonLabel));
    }

    expect(find.text('Call Complete'), findsOneWidget);
    expect(repository.state.practiceHistory.length, 1);
    expect(
      repository.state.practiceHistory.first.correctCount,
      topic.practicePrompts.length,
    );
    expect(repository.state.isTopicCompleted(topic.id), isTrue);
  });
}
