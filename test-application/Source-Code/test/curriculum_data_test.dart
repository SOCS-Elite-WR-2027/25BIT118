import 'package:flutter_test/flutter_test.dart';

import 'package:calloralang/data/curriculum_data.dart';

void main() {
  group('curriculum data', () {
    test('provides six or more topics across four categories', () {
      expect(topicCategories.length, 4);
      expect(curriculumTopics.length, greaterThanOrEqualTo(6));
      expect(
        curriculumTopics.map((topic) => topic.categoryId).toSet().length,
        4,
      );

      for (final topic in curriculumTopics) {
        expect(topic.guidanceTips, isNotEmpty);
        expect(topic.exampleDialogue, isNotEmpty);
        expect(topic.keyPhrases, isNotEmpty);
        expect(topic.practicePrompts, isNotEmpty);
        expect(topic.difficulty, isNotEmpty);
        expect(findCategoryById(topic.categoryId), isNotNull);
      }
    });

    test('practice prompts have valid options and answer indexes', () {
      for (final topic in curriculumTopics) {
        for (final prompt in topic.practicePrompts) {
          expect(prompt.options.length, greaterThanOrEqualTo(2));
          expect(prompt.correctIndex, greaterThanOrEqualTo(0));
          expect(prompt.correctIndex, lessThan(prompt.options.length));
          expect(prompt.correctAnswer, prompt.options[prompt.correctIndex]);
          expect(prompt.explanation, isNotEmpty);
        }
      }
    });

    test('lookup helpers resolve known ids and daily phrase is stable', () {
      final topic = findTopicById('introductions');
      expect(topic, isNotNull);
      expect(topicsForCategory('greetings').length, 2);
      expect(categoryTitleFor('greetings'), 'Greetings & Openers');
      expect(findPhraseById('p_intro_1')?.topicId, 'introductions');
      expect(findPhraseById('missing'), isNull);
      expect(
        nextRecommendedTopic(const {'introductions'}).id,
        'requesting_person',
      );

      final date = DateTime(2026, 12, 20);
      expect(dailyPhrase(date), dailyPhrase(date));
      expect(allCurriculumPhrases, contains(dailyPhrase(date)));
    });
  });
}
