import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String prefDarkMode = 'dark_mode';

final ValueNotifier<ThemeMode> themeMode =
    ValueNotifier<ThemeMode>(ThemeMode.dark);

Future<void> loadTheme() async {
  final bool? isDark = await SharedPreferencesAsync().getBool(prefDarkMode);
  if (isDark == false) {
    themeMode.value = ThemeMode.light;
  } else {
    themeMode.value = ThemeMode.dark;
  }
}

Future<void> setDarkMode(bool isDark) async {
  if (isDark) {
    themeMode.value = ThemeMode.dark;
  } else {
    themeMode.value = ThemeMode.light;
  }
  await SharedPreferencesAsync().setBool(prefDarkMode, isDark);
}
