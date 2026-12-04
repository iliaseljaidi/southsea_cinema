import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:southsea_cinema/theme_controller.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    themeMode.value = ThemeMode.dark;
  });

  test('uses dark mode when nothing is saved', () async {
    await loadTheme();
    expect(themeMode.value, ThemeMode.dark);
  });

  test('loads a saved light mode', () async {
    await setDarkMode(false);
    themeMode.value = ThemeMode.dark;

    await loadTheme();
    expect(themeMode.value, ThemeMode.light);
  });

  test('switches back to dark mode', () async {
    await setDarkMode(false);
    await setDarkMode(true);
    expect(themeMode.value, ThemeMode.dark);
  });
}
