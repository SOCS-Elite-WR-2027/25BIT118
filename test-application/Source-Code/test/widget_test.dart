import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:calloralang/main.dart';

void main() {
  testWidgets('CalloraLang shell shows 4 tabs and switches views',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CalloraLangApp());

    // Initial Home tab content.
    expect(find.text('CalloraLang'), findsOneWidget);
    expect(find.text('Speak clearly on every phone call.'), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(4));

    final navBar = find.byType(NavigationBar);

    // Switch to Topics tab.
    await tester.tap(find.descendant(of: navBar, matching: find.text('Topics')));
    await tester.pumpAndSettle();
    expect(find.text('Telephone Conversation Topics'), findsOneWidget);

    // Switch to Practice tab.
    await tester.tap(find.descendant(of: navBar, matching: find.text('Practice')));
    await tester.pumpAndSettle();
    expect(find.text('Interactive Call Simulator'), findsOneWidget);

    // Switch to Progress tab.
    await tester.tap(find.descendant(of: navBar, matching: find.text('Progress')));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Offline-First Progress Record'), findsOneWidget);
  });

  testWidgets('Theme toggle switches MaterialApp between light and dark',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CalloraLangApp());

    final initialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(initialApp.themeMode, ThemeMode.system);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    final darkApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(darkApp.themeMode, ThemeMode.dark);

    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();

    final lightApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(lightApp.themeMode, ThemeMode.light);
  });
}
