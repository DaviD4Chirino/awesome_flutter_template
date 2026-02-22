import 'package:flutter/material.dart';

abstract class ThemeRepository {
  Future<void> saveThemeMode(ThemeMode themeMode);
  ThemeMode loadThemeMode();
}
