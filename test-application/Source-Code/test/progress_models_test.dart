import 'package:flutter_test/flutter_test.dart';

import 'package:calloralang/models/progress_models.dart';

void main() {
  group('progress models', () {
    test('JSON round trip preserves all progress fields', () {
      final record = PracticeRecord(
        topicId: 'introductions',
        topicTitle: 'Answering & Introducing Yourself',
        correctCount: 3,
        totalCount: 3,
        completedAtIso: '2026-12-20T10:00:00.000Z',
      );
      final progress = UserProgress(
        completedTopicIds: {'introductions'},
        learnedPhraseIds: {'p_intro_1'},
        bookmarkedPhraseIds: {'p_intro_2'},
        topicNotes: {'introductions': 'Speak slowly.'},
        practiceHistory: [record],
        themeModeName: 'dark',
      );

      expect(UserProgress.fromJson(progress.toJson()), progress);
      expect(PracticeRecord.fromJson(record.toJson()), record);
    });

    test('toggles, notes, and practice records update immutably', () {
      final empty = UserProgress.empty();

      final completed = empty.toggleTopicCompleted('introductions');
      expect(completed.isTopicCompleted('introductions'), isTrue);
      expect(empty.isTopicCompleted('introductions'), isFalse);
      expect(
        completed.toggleTopicCompleted('introductions').completedTopicIds,
        isEmpty,
      );

      final learned = empty.togglePhraseLearned('p_intro_1');
      final bookmarked = learned.togglePhraseBookmarked('p_intro_2');
      expect(bookmarked.isPhraseLearned('p_intro_1'), isTrue);
      expect(bookmarked.isPhraseBookmarked('p_intro_2'), isTrue);
      expect(
        bookmarked.togglePhraseBookmarked('p_intro_2').bookmarkedPhraseIds,
        isEmpty,
      );

      final noted = empty.saveNote('introductions', '  Remember the number.  ');
      expect(noted.noteFor('introductions'), '  Remember the number.  ');
      expect(noted.saveNote('introductions', '   ').topicNotes, isEmpty);

      final record = PracticeRecord(
        topicId: 'introductions',
        topicTitle: 'Answering & Introducing Yourself',
        correctCount: 2,
        totalCount: 3,
        completedAtIso: '2026-12-20T10:00:00.000Z',
      );
      final history = empty.addPracticeRecord(record);
      expect(history.practiceHistory, [record]);
      expect(history.practiceHistory.first.score, closeTo(2 / 3, 0.0001));
    });

    test('invalid stored values are normalized', () {
      final progress = UserProgress.fromJson({
        'completedTopicIds': ['introductions', 42],
        'learnedPhraseIds': 'not-a-list',
        'bookmarkedPhraseIds': ['p_intro_1'],
        'topicNotes': {'introductions': 'Saved'},
        'practiceHistory': [
          {
            'topicId': 'introductions',
            'topicTitle': 'Intro',
            'correctCount': 9,
            'totalCount': 3,
            'completedAtIso': '2026-12-20T10:00:00.000Z',
          },
        ],
        'themeModeName': 'unknown',
      });

      expect(progress.completedTopicIds, {'introductions'});
      expect(progress.learnedPhraseIds, isEmpty);
      expect(progress.bookmarkedPhraseIds, {'p_intro_1'});
      expect(progress.themeModeName, 'system');
      expect(progress.practiceHistory.single.correctCount, 3);
      expect(progress.practiceHistory.single.totalCount, 3);
    });
  });
}
