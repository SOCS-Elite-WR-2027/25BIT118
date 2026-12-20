# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [7b1454b] - 2026-12-20 17:45:07 IST

- **Progression**: `da31762` --> `8b28562` --> `7b1454b`
- **Old Commit Hash**: `da31762` (changelog commit: `8b28562`)
- **New Commit Hash**: `7b1454b`
- **Timestamp (IST)**: `2026-12-20 17:45:07 IST`
- **Commit Message**: `feat(brand): set CalloraLang app logo for Android, web, and AppBar`

### Progression Summary
Added Source-Code/assets/images/app_logo.png (447x447 transparent rounded PNG) generated from the user-provided images.jpg.
Registered the logo in pubspec.yaml and replaced the AppShell AppBar placeholder icon with the bundled image.
Regenerated Android mipmap launcher icons (mdpi through xxxhdpi) and Web/PWA icons (favicon, Icon-192/512, maskable 192/512).
Verified flutter analyze (0 issues) and flutter test (13/13 passed); APK/AAB binaries remain excluded from git.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-20__15-01-46.log (2.8 KB) covers the latest recorded session through 15:55 IST.
It records searching Chrome for a modern CalloraLang app logo, saving the page assets, and typing 'set the logo for this app' in VS Code.
It also shows earlier Snipping Tool captures of CalloraLang in Chrome and copying them into the screenshots folder.
No newer log entries were written after the server restart around 17:32 IST.

---

## [da31762] - 2026-12-20 15:37:48 IST

- **Progression**: `dee5225` --> `da31762`
- **Old Commit Hash**: `dee5225`
- **New Commit Hash**: `da31762`
- **Timestamp (IST)**: `2026-12-20 15:37:48 IST`
- **Commit Message**: `feat(app): finalize CalloraLang source, tests, and screenshots`

### Progression Summary
Updated IMPLEMENTATION_PLAN.md Section 7 with verified tool, remote, and keylogger findings.
Added the CalloraLang Flutter Android and Web project (16 lib/ files, 7 test/ files, 13/13 tests passing, 0 analyze issues).
Committed screenshots 01-app-shell.png through 05-interactive-practice.png under assets/screenshots/ (01 captured VS Code; 06 not present).
Built release APK (47.55 MB) and AAB (47.48 MB) locally in apk/ without committing the binaries.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-20__15-01-46.log covers the latest session recorded by klog_main.exe (PID 7048).
It records Snipping Tool captures, opening the screenshots folder in File Explorer, typing yes in VS Code to approve the commit, and viewing CalloraLang in Chrome.
check.ps1 still reports klog.exe as not built because it looks for klog.exe rather than klog_main.exe.
The logged confirmation matches creating this final commit checkpoint.

---

## [b4f54da] - 2026-12-20 11:29:15 IST

- **Progression**: `0bc95d4` --> `b4f54da`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `b4f54da`
- **Timestamp (IST)**: `2026-12-20 11:29:15 IST`
- **Commit Message**: `first commit`

### Progression Summary
Updated PROMPT.md with the CalloraLang app name, problem statement, and expected outcome.
Added IMPLEMENTATION_PLAN.md defining screens, 4-tab bottom nav, offline-first data models, Material 3 theme, and milestones M1-M6.
Recorded the baseline planning checkpoint inside test-application/ prior to Flutter scaffolding.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-20__11-12-52.log (2.5 KB) covers this session in VS Code and Chrome.
It records checking the 25BIT118 GitHub repo, running git remote and git add commands, editing PROMPT.md fields, and typing first commit.
The logged edits match the committed PROMPT.md update; IMPLEMENTATION_PLAN.md was already present untracked in the repo.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
