import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:southsea_cinema/theme_controller.dart';
import 'package:southsea_cinema/views/settings_view.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    themeMode.value = ThemeMode.dark;
  });

  testWidgets('switching to light mode is saved', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: SettingsView()));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('dark_mode')));
    await tester.pumpAndSettle();

    expect(themeMode.value, ThemeMode.light);
    expect(await SharedPreferencesAsync().getBool(prefDarkMode), isFalse);
  });

  testWidgets('profile is saved', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: SettingsView()));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Alex Smith');
    await tester.ensureVisible(find.text('Save Settings'));
    await tester.tap(find.text('Save Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Settings saved'), findsOneWidget);
    expect(await SharedPreferencesAsync().getString(prefName), 'Alex Smith');
  });
}
