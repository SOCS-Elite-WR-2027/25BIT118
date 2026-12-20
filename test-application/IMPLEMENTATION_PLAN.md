# CalloraLang — Implementation Plan

## 1. Goal

**Domain:** CalloraLang  
**Goal:** Build an offline-first Flutter mobile application that helps learners study and practice telephone conversations through organized topic modules, clear call etiquette guidance, realistic dialogue examples, interactive roleplay practice, and personal progress tracking to record what has been learned or completed.

---

## 2. Screens & Bottom Navigation

### Bottom Navigation Items (4 Tabs)
1. **Home** — Daily telephone phrase spotlight, overall learning progress summary, quick-resume topic card, and fast shortcuts.
2. **Topics** — Organized telephone conversation modules with category filter chips, keyword search, and completion badges.
3. **Practice** — Scenario selector for interactive telephone roleplay sessions and recent practice attempt summaries.
4. **Progress** — Personal learning record showing completed topics, learned/bookmarked phrases, practice history, study notes, and theme settings.

### Detail / Pushed Screens
- **Topic Detail Screen** — Displays topic-specific guidance (do's & don'ts), structured example call dialogue, interactive phrase bank (learned & bookmark toggles), and editable personal notes.
- **Call Simulator Screen** — Focused turn-by-turn interactive telephone conversation practice with caller prompts, contextual hints, multiple-choice responses, instant feedback, and automatic completion/score recording.

---

## 3. Data Model & Offline-First Persistence

### Curated Curriculum Models (`lib/models/topic_models.dart`)
- `TopicCategory`: `id`, `title`, `subtitle`, `iconCodePoint` / `categoryKey`
- `PhraseItem`: `id`, `topicId`, `phrase`, `meaning`, `usageContext`, `politenessLevel`
- `DialogueTurn`: `speaker`, `text`, `coachingNote`
- `PracticePrompt`: `id`, `callerLine`, `contextHint`, `options`, `correctIndex`, `explanation`
- `ConversationTopic`: `id`, `categoryId`, `title`, `difficulty`, `overview`, `guidanceTips`, `exampleDialogue`, `keyPhrases`, `practicePrompts`

### Local Progress & Persistence (`lib/models/progress_models.dart`, `lib/services/progress_repository.dart`)
- `PracticeRecord`: `topicId`, `topicTitle`, `correctCount`, `totalCount`, `completedAtIso`
- `UserProgress`:
  - `completedTopicIds` (`Set<String>`)
  - `learnedPhraseIds` (`Set<String>`)
  - `bookmarkedPhraseIds` (`Set<String>`)
  - `topicNotes` (`Map<String, String>`)
  - `practiceHistory` (`List<PracticeRecord>`)
  - `themeModeName` (`'system' | 'light' | 'dark'`)
- **Persistence approach:** 100% offline-first using `shared_preferences` storing JSON-encoded `UserProgress` under a versioned key (`calloralang_progress_v1`). A `ProgressStore` abstraction allows an in-memory implementation for fast, deterministic unit and widget tests. No login or network connectivity is required.

---

## 4. Theme & `lib/` Folder Structure

### Material 3 Theme (`lib/theme/app_theme.dart`)
- Uses Material 3 (`useMaterial3: true`) with both **Light** and **Dark** `ThemeData` generated from a calm, readable communication palette (`ColorScheme.fromSeed(seedColor: Color(0xFF1D5D9B))`).
- Consistent card elevation/borders, high-contrast typography for dialogue bubbles, and clear semantic colors for correct/incorrect practice feedback.

### Folder-by-Folder `lib/` Structure
```text
Source-Code/lib/
├── main.dart
├── theme/
│   └── app_theme.dart
├── models/
│   ├── topic_models.dart
│   └── progress_models.dart
├── data/
│   └── curriculum_data.dart
├── services/
│   └── progress_repository.dart
├── screens/
│   ├── app_shell.dart
│   ├── home_screen.dart
│   ├── topics_screen.dart
│   ├── topic_detail_screen.dart
│   ├── practice_screen.dart
│   ├── call_simulator_screen.dart
│   └── progress_screen.dart
└── widgets/
    ├── topic_card.dart
    ├── phrase_tile.dart
    └── stat_summary_card.dart
```

---

## 5. Milestones (M1 – M6)

| Milestone | Scope & Deliverables | Screenshot Produced |
| :--- | :--- | :--- |
| **M1 — App Shell & Material 3 Theme** | Set up `app_theme.dart` (light/dark M3), `app_shell.dart` with 4-tab `NavigationBar`, and clean initial tab views + theme switch stub. | `assets/screenshots/01-app-shell.png` |
| **M2 — Models, Curriculum & Local Store** | Implement `topic_models.dart`, `progress_models.dart`, `curriculum_data.dart` (6+ telephone conversation topics across categories), `progress_repository.dart`, and wire `HomeScreen` overview. | `assets/screenshots/02-home-overview.png` |
| **M3 — Topics Browser & Guidance Detail** | Build `TopicsScreen` (search + category filter chips + completion badge) and `TopicDetailScreen` (guidance tips + structured example call script + mark-complete toggle). | `assets/screenshots/03-topics-and-guidance.png` |
| **M4 — Phrase Bank & Personal Study Notes** | Complete interactive phrase bank (`PhraseTile` learned/bookmark toggles), per-topic saved notes on `TopicDetailScreen`, and live daily phrase / resume card on `HomeScreen`. | `assets/screenshots/04-phrase-bank-notes.png` |
| **M5 — Interactive Telephone Practice** | Build `PracticeScreen` scenario launcher and `CallSimulatorScreen` with turn-by-turn prompts, response options, coaching feedback, and saved `PracticeRecord` results. | `assets/screenshots/05-interactive-practice.png` |
| **M6 — Progress Dashboard & Full Test Suite** | Build `ProgressScreen` (completed topics, learned/bookmarked phrases filter, practice history log, persisted theme switcher, reset dialog) and finalize unit + widget tests. | `assets/screenshots/06-progress-history.png` |

---

## 6. Verification at Each Milestone

1. Run `flutter analyze` inside `Source-Code/` — require **0 errors/warnings**.
2. Run `flutter test` inside `Source-Code/` — all unit and widget tests pass.
3. Run `flutter run -d chrome --web-port=8080`, verify the new milestone behavior in Chrome, and capture the corresponding screenshot into `assets/screenshots/NN-short-name.png`.
4. Checkpoint commit via `commit-progression-changelog-builder` (primary commit + `docs(changelog): record progression for <hash>` + push to `origin`).

---

## 7. Risks & Open Questions

1. **CLI Tools in Environment (`flutter` PASS, `adb` not on `PATH`):** Step 1 audit verified `Flutter 3.50.3` (Dart `3.14.3`), `Git 2.56.1`, `Python 3.14.5`, and `OpenCode 1.19.6` are installed and on `PATH`. Only `adb` is missing from `PATH`, though `adb.exe` exists at `%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe` (0 Android devices/emulators currently attached).
2. **Repository Root & `origin` Remote (No Push Yet):** Development stays in `test-application/`. Keep the existing `origin` unchanged (`Common-Template.git`) and do **not** push until the user provides the correct target repository URL. The parent workspace folder (`mobile application/`) has a separate uninitialized `.git` repo that should not be pushed to.
3. **OpenCode User Config & Windows Keylogger:** Global OpenCode config (`~/.config/opencode/opencode.jsonc`) and repo config (`opencode.json`) are present. Windows keylogger logs exist in `setup/keylogger/Windows/logs/` (newest: `2026-12-20__11-12-52.log`); full status check via `setup/keylogger/Windows/check.ps1` runs in Step 5.
