import 'package:flutter/foundation.dart';

enum PolitenessLevel {
  formal('Formal'),
  neutral('Neutral'),
  casual('Casual');

  const PolitenessLevel(this.label);

  final String label;
}

@immutable
class TopicCategory {
  const TopicCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconCodePoint,
    required this.categoryKey,
  });

  final String id;
  final String title;
  final String subtitle;
  final int iconCodePoint;
  final String categoryKey;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TopicCategory &&
          other.id == id &&
          other.title == title &&
          other.subtitle == subtitle &&
          other.iconCodePoint == iconCodePoint &&
          other.categoryKey == categoryKey;

  @override
  int get hashCode => Object.hash(
        id,
        title,
        subtitle,
        iconCodePoint,
        categoryKey,
      );
}

@immutable
class PhraseItem {
  const PhraseItem({
    required this.id,
    required this.topicId,
    required this.phrase,
    required this.meaning,
    required this.usageContext,
    required this.politenessLevel,
  });

  final String id;
  final String topicId;
  final String phrase;
  final String meaning;
  final String usageContext;
  final PolitenessLevel politenessLevel;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhraseItem &&
          other.id == id &&
          other.topicId == topicId &&
          other.phrase == phrase &&
          other.meaning == meaning &&
          other.usageContext == usageContext &&
          other.politenessLevel == politenessLevel;

  @override
  int get hashCode => Object.hash(
        id,
        topicId,
        phrase,
        meaning,
        usageContext,
        politenessLevel,
      );
}

@immutable
class DialogueTurn {
  const DialogueTurn({
    required this.speaker,
    required this.text,
    required this.coachingNote,
  });

  final String speaker;
  final String text;
  final String coachingNote;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DialogueTurn &&
          other.speaker == speaker &&
          other.text == text &&
          other.coachingNote == coachingNote;

  @override
  int get hashCode => Object.hash(speaker, text, coachingNote);
}

@immutable
class PracticePrompt {
  const PracticePrompt({
    required this.id,
    required this.callerLine,
    required this.contextHint,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  }) : assert(options.length >= 2),
       assert(correctIndex >= 0 && correctIndex < options.length);

  final String id;
  final String callerLine;
  final String contextHint;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  String get correctAnswer => options[correctIndex];

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PracticePrompt &&
          other.id == id &&
          other.callerLine == callerLine &&
          other.contextHint == contextHint &&
          other.options.length == options.length &&
          other.correctIndex == correctIndex &&
          other.explanation == explanation &&
          _sameList(other.options, options);

  @override
  int get hashCode => Object.hash(
        id,
        callerLine,
        contextHint,
        Object.hashAll(options),
        correctIndex,
        explanation,
      );

  static bool _sameList(List<String> a, List<String> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

@immutable
class ConversationTopic {
  const ConversationTopic({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.difficulty,
    required this.overview,
    required this.guidanceTips,
    required this.exampleDialogue,
    required this.keyPhrases,
    required this.practicePrompts,
  });

  final String id;
  final String categoryId;
  final String title;
  final String difficulty;
  final String overview;
  final List<String> guidanceTips;
  final List<DialogueTurn> exampleDialogue;
  final List<PhraseItem> keyPhrases;
  final List<PracticePrompt> practicePrompts;

  bool get hasPractice => practicePrompts.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ConversationTopic &&
          other.id == id &&
          other.categoryId == categoryId &&
          other.title == title &&
          other.difficulty == difficulty &&
          other.overview == overview;

  @override
  int get hashCode => Object.hash(id, categoryId, title, difficulty, overview);
}
