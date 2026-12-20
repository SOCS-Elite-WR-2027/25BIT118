import 'package:flutter/foundation.dart';

@immutable
class PracticeRecord {
  const PracticeRecord({
    required this.topicId,
    required this.topicTitle,
    required this.correctCount,
    required this.totalCount,
    required this.completedAtIso,
  }) : assert(correctCount >= 0),
       assert(totalCount > 0),
       assert(correctCount <= totalCount);

  final String topicId;
  final String topicTitle;
  final int correctCount;
  final int totalCount;
  final String completedAtIso;

  double get score => correctCount / totalCount;

  Map<String, dynamic> toJson() => {
        'topicId': topicId,
        'topicTitle': topicTitle,
        'correctCount': correctCount,
        'totalCount': totalCount,
        'completedAtIso': completedAtIso,
      };

  factory PracticeRecord.fromJson(Map<String, dynamic> json) {
    final total = _readInt(json['totalCount'], fallback: 1);
    final correct = _readInt(json['correctCount'], fallback: 0);
    return PracticeRecord(
      topicId: _readString(json['topicId']),
      topicTitle: _readString(json['topicTitle']),
      correctCount: correct.clamp(0, total),
      totalCount: total < 1 ? 1 : total,
      completedAtIso: _readString(
        json['completedAtIso'],
        fallback: DateTime.now().toUtc().toIso8601String(),
      ),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PracticeRecord &&
          other.topicId == topicId &&
          other.topicTitle == topicTitle &&
          other.correctCount == correctCount &&
          other.totalCount == totalCount &&
          other.completedAtIso == completedAtIso;

  @override
  int get hashCode =>
      Object.hash(topicId, topicTitle, correctCount, totalCount, completedAtIso);

  static int _readInt(Object? value, {required int fallback}) =>
      value is int ? value : fallback;

  static String _readString(Object? value, {String fallback = ''}) =>
      value is String && value.isNotEmpty ? value : fallback;
}

@immutable
class UserProgress {
  const UserProgress({
    this.completedTopicIds = const <String>{},
    this.learnedPhraseIds = const <String>{},
    this.bookmarkedPhraseIds = const <String>{},
    this.topicNotes = const <String, String>{},
    this.practiceHistory = const <PracticeRecord>[],
    this.themeModeName = 'system',
  });

  final Set<String> completedTopicIds;
  final Set<String> learnedPhraseIds;
  final Set<String> bookmarkedPhraseIds;
  final Map<String, String> topicNotes;
  final List<PracticeRecord> practiceHistory;
  final String themeModeName;

  static const supportedThemeModes = <String>{'system', 'light', 'dark'};
  static const storageKey = 'calloralang_progress_v1';

  factory UserProgress.empty() => const UserProgress();

  bool isTopicCompleted(String topicId) => completedTopicIds.contains(topicId);

  bool isPhraseLearned(String phraseId) => learnedPhraseIds.contains(phraseId);

  bool isPhraseBookmarked(String phraseId) =>
      bookmarkedPhraseIds.contains(phraseId);

  String noteFor(String topicId) => topicNotes[topicId] ?? '';

  int get completedTopicsCount => completedTopicIds.length;

  int get learnedPhrasesCount => learnedPhraseIds.length;

  int get bookmarkedPhrasesCount => bookmarkedPhraseIds.length;

  int get practiceSessionsCount => practiceHistory.length;

  UserProgress copyWith({
    Set<String>? completedTopicIds,
    Set<String>? learnedPhraseIds,
    Set<String>? bookmarkedPhraseIds,
    Map<String, String>? topicNotes,
    List<PracticeRecord>? practiceHistory,
    String? themeModeName,
  }) {
    return UserProgress(
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      learnedPhraseIds: learnedPhraseIds ?? this.learnedPhraseIds,
      bookmarkedPhraseIds: bookmarkedPhraseIds ?? this.bookmarkedPhraseIds,
      topicNotes: topicNotes ?? this.topicNotes,
      practiceHistory: practiceHistory ?? this.practiceHistory,
      themeModeName: themeModeName ?? this.themeModeName,
    );
  }

  UserProgress toggleTopicCompleted(String topicId) {
    final next = Set<String>.from(completedTopicIds);
    if (!next.remove(topicId)) next.add(topicId);
    return copyWith(completedTopicIds: next);
  }

  UserProgress markTopicComplete(String topicId) {
    if (completedTopicIds.contains(topicId)) return this;
    final next = Set<String>.from(completedTopicIds)..add(topicId);
    return copyWith(completedTopicIds: next);
  }

  UserProgress togglePhraseLearned(String phraseId) {
    final next = Set<String>.from(learnedPhraseIds);
    if (!next.remove(phraseId)) next.add(phraseId);
    return copyWith(learnedPhraseIds: next);
  }

  UserProgress togglePhraseBookmarked(String phraseId) {
    final next = Set<String>.from(bookmarkedPhraseIds);
    if (!next.remove(phraseId)) next.add(phraseId);
    return copyWith(bookmarkedPhraseIds: next);
  }

  UserProgress saveNote(String topicId, String note) {
    final trimmed = note.trim();
    final next = Map<String, String>.from(topicNotes);
    if (trimmed.isEmpty) {
      next.remove(topicId);
    } else {
      next[topicId] = note;
    }
    return copyWith(topicNotes: next);
  }

  UserProgress addPracticeRecord(PracticeRecord record) {
    final next = <PracticeRecord>[record, ...practiceHistory];
    if (next.length > 30) next.removeRange(30, next.length);
    return copyWith(practiceHistory: next);
  }

  UserProgress clearLearnerData() {
    return copyWith(
      completedTopicIds: const <String>{},
      learnedPhraseIds: const <String>{},
      bookmarkedPhraseIds: const <String>{},
      topicNotes: const <String, String>{},
      practiceHistory: const <PracticeRecord>[],
    );
  }

  Map<String, dynamic> toJson() => {
        'completedTopicIds': completedTopicIds.toList()..sort(),
        'learnedPhraseIds': learnedPhraseIds.toList()..sort(),
        'bookmarkedPhraseIds': bookmarkedPhraseIds.toList()..sort(),
        'topicNotes': topicNotes,
        'practiceHistory':
            practiceHistory.map((record) => record.toJson()).toList(),
        'themeModeName': themeModeName,
      };

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    final themeName = json['themeModeName'];
    final notes = <String, String>{};
    final rawNotes = json['topicNotes'];
    if (rawNotes is Map) {
      rawNotes.forEach((key, value) {
        if (key is String && value is String && value.isNotEmpty) {
          notes[key] = value;
        }
      });
    }
    return UserProgress(
      completedTopicIds: _readStringSet(json['completedTopicIds']),
      learnedPhraseIds: _readStringSet(json['learnedPhraseIds']),
      bookmarkedPhraseIds: _readStringSet(json['bookmarkedPhraseIds']),
      topicNotes: notes,
      practiceHistory: _readRecords(json['practiceHistory']),
      themeModeName: themeName is String && supportedThemeModes.contains(themeName)
          ? themeName
          : 'system',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProgress &&
          _sameSet(other.completedTopicIds, completedTopicIds) &&
          _sameSet(other.learnedPhraseIds, learnedPhraseIds) &&
          _sameSet(other.bookmarkedPhraseIds, bookmarkedPhraseIds) &&
          _sameMap(other.topicNotes, topicNotes) &&
          _sameList(other.practiceHistory, practiceHistory) &&
          other.themeModeName == themeModeName;

  @override
  int get hashCode => Object.hash(
        Object.hashAll(completedTopicIds),
        Object.hashAll(learnedPhraseIds),
        Object.hashAll(bookmarkedPhraseIds),
        Object.hashAll(topicNotes.entries),
        Object.hashAll(practiceHistory),
        themeModeName,
      );

  static Set<String> _readStringSet(Object? value) {
    if (value is! List) return const <String>{};
    return value.whereType<String>().toSet();
  }

  static List<PracticeRecord> _readRecords(Object? value) {
    if (value is! List) return const <PracticeRecord>[];
    final records = <PracticeRecord>[];
    for (final item in value) {
      if (item is Map<String, dynamic>) {
        records.add(PracticeRecord.fromJson(item));
      } else if (item is Map) {
        records.add(PracticeRecord.fromJson(Map<String, dynamic>.from(item)));
      }
    }
    return List<PracticeRecord>.unmodifiable(records);
  }

  static bool _sameSet(Set<String> a, Set<String> b) {
    if (a.length != b.length) return false;
    return a.every(b.contains);
  }

  static bool _sameMap(Map<String, String> a, Map<String, String> b) {
    if (a.length != b.length) return false;
    for (final entry in a.entries) {
      if (b[entry.key] != entry.value) return false;
    }
    return true;
  }

  static bool _sameList(List<PracticeRecord> a, List<PracticeRecord> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
