import 'package:flutter_test/flutter_test.dart';

import 'package:calloralang/models/progress_models.dart';
import 'package:calloralang/services/progress_repository.dart';

void main() {
  group('progress repository', () {
    test('in-memory store persists updates', () async {
      final store = InMemoryProgressStore();
      final repository = ProgressRepository(store: store);
      await repository.load();

      await repository.markTopicComplete('introductions');
      await repository.togglePhraseLearned('p_intro_1');
      await repository.togglePhraseBookmarked('p_intro_2');
      await repository.saveTopicNote('introductions', 'Keep it natural.');
      await repository.setThemeModeName('dark');

      final saved = await store.load();
      expect(saved.isTopicCompleted('introductions'), isTrue);
      expect(saved.isPhraseLearned('p_intro_1'), isTrue);
      expect(saved.isPhraseBookmarked('p_intro_2'), isTrue);
      expect(saved.noteFor('introductions'), 'Keep it natural.');
      expect(saved.themeModeName, 'dark');
      expect(repository.state, saved);
    });

    test('reset clears learner data but keeps theme choice', () async {
      final initial = UserProgress(
        completedTopicIds: {'introductions'},
        learnedPhraseIds: {'p_intro_1'},
        themeModeName: 'light',
      );
      final repository = ProgressRepository(
        store: InMemoryProgressStore(initial),
      );
      await repository.load();

      await repository.resetLearnerData();

      expect(repository.state.completedTopicIds, isEmpty);
      expect(repository.state.learnedPhraseIds, isEmpty);
      expect(repository.state.themeModeName, 'light');
    });
  });
}
