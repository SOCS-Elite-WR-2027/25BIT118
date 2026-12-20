import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/progress_models.dart';

abstract interface class ProgressStore {
  Future<UserProgress> load();

  Future<void> save(UserProgress progress);

  Future<void> clear();
}

class InMemoryProgressStore implements ProgressStore {
  InMemoryProgressStore([UserProgress? initial])
      : _progress = initial ?? UserProgress.empty();

  UserProgress _progress;

  @override
  Future<UserProgress> load() async => _progress;

  @override
  Future<void> save(UserProgress progress) async {
    _progress = progress;
  }

  @override
  Future<void> clear() async {
    _progress = UserProgress.empty();
  }
}

class SharedPreferencesProgressStore implements ProgressStore {
  SharedPreferencesProgressStore({
    this._preferences,
    this.key = UserProgress.storageKey,
  });

  final SharedPreferences? _preferences;
  final String key;

  @override
  Future<UserProgress> load() async {
    final preferences = _preferences ?? await SharedPreferences.getInstance();
    final encoded = preferences.getString(key);
    if (encoded == null || encoded.isEmpty) return UserProgress.empty();
    try {
      final decoded = jsonDecode(encoded);
      if (decoded is Map<String, dynamic>) {
        return UserProgress.fromJson(decoded);
      }
      if (decoded is Map) {
        return UserProgress.fromJson(Map<String, dynamic>.from(decoded));
      }
    } on FormatException {
      return UserProgress.empty();
    } on TypeError {
      return UserProgress.empty();
    }
    return UserProgress.empty();
  }

  @override
  Future<void> save(UserProgress progress) async {
    final preferences = _preferences ?? await SharedPreferences.getInstance();
    await preferences.setString(key, jsonEncode(progress.toJson()));
  }

  @override
  Future<void> clear() async {
    final preferences = _preferences ?? await SharedPreferences.getInstance();
    await preferences.remove(key);
  }
}

class ProgressRepository extends ChangeNotifier {
  ProgressRepository({required this._store});

  final ProgressStore _store;

  UserProgress _state = UserProgress.empty();
  bool _isLoaded = false;
  Object? _lastError;

  UserProgress get state => _state;
  bool get isLoaded => _isLoaded;
  Object? get lastError => _lastError;

  Future<void> load() async {
    try {
      _state = await _store.load();
      _lastError = null;
    } catch (error) {
      _lastError = error;
      _state = UserProgress.empty();
    }
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> update(UserProgress Function(UserProgress current) updater) async {
    final next = updater(_state);
    try {
      await _store.save(next);
      _state = next;
      _lastError = null;
    } catch (error) {
      _lastError = error;
    }
    notifyListeners();
  }

  Future<void> toggleTopicCompleted(String topicId) {
    return update((current) => current.toggleTopicCompleted(topicId));
  }

  Future<void> markTopicComplete(String topicId) {
    return update((current) => current.markTopicComplete(topicId));
  }

  Future<void> togglePhraseLearned(String phraseId) {
    return update((current) => current.togglePhraseLearned(phraseId));
  }

  Future<void> togglePhraseBookmarked(String phraseId) {
    return update((current) => current.togglePhraseBookmarked(phraseId));
  }

  Future<void> saveTopicNote(String topicId, String note) {
    return update((current) => current.saveNote(topicId, note));
  }

  Future<void> addPracticeRecord(PracticeRecord record) {
    return update((current) => current.addPracticeRecord(record));
  }

  Future<void> savePracticeResult(PracticeRecord record, String topicId) {
    return update((current) => current
        .addPracticeRecord(record)
        .markTopicComplete(topicId));
  }

  Future<void> setThemeModeName(String name) {
    if (!UserProgress.supportedThemeModes.contains(name)) return Future.value();
    return update((current) => current.copyWith(themeModeName: name));
  }

  Future<void> resetLearnerData() {
    return update((current) => current.clearLearnerData());
  }
}
