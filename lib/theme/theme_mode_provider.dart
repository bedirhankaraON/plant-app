import 'package:flutter/material.dart';

class ThemeModeProvider {
  ThemeModeProvider._();

  static final ValueNotifier<ThemeMode> _themeMode = ValueNotifier<ThemeMode>(ThemeMode.system);

  static ValueNotifier<ThemeMode> get themeMode => _themeMode;

  static ThemeMode get current => _themeMode.value;

  static void toggleTheme() {
    _themeMode.value = _themeMode.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }
}
