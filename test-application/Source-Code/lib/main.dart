import 'package:material_ui/material_ui.dart';

import 'screens/app_shell.dart';
import 'services/progress_repository.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const CalloraLangApp());
}

/// Root widget for the CalloraLang offline-first telephone conversation app.
class CalloraLangApp extends StatefulWidget {
  const CalloraLangApp({super.key, this.store});

  final ProgressStore? store;

  @override
  State<CalloraLangApp> createState() => _CalloraLangAppState();
}

class _CalloraLangAppState extends State<CalloraLangApp> {
  late final ProgressRepository _repository;
  ThemeMode _themeMode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    _repository = ProgressRepository(
      store: widget.store ?? SharedPreferencesProgressStore(),
    );
    _repository.addListener(_handleProgressChanged);
    _repository.load();
  }

  @override
  void dispose() {
    _repository.removeListener(_handleProgressChanged);
    _repository.dispose();
    super.dispose();
  }

  void _handleProgressChanged() {
    if (!mounted) return;
    final savedMode = _themeModeFromName(_repository.state.themeModeName);
    if (_themeMode == savedMode) return;
    setState(() => _themeMode = savedMode);
  }

  void _handleThemeModeChanged(ThemeMode mode) {
    if (_themeMode != mode) setState(() => _themeMode = mode);
    _repository.setThemeModeName(mode.name);
  }

  ThemeMode _themeModeFromName(String name) {
    return switch (name) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CalloraLang',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: AppShell(
        repository: _repository,
        themeMode: _themeMode,
        onThemeModeChanged: _handleThemeModeChanged,
      ),
    );
  }
}
