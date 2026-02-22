import 'package:awesome_flutter_template/common/repositories/theme_repository.dart';
import 'package:awesome_flutter_template/common/services/local_storage_service.dart';
import 'package:awesome_flutter_template/tokens/utils/modules/local_storage/models/local_storage_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class ThemeLocalStorageRepository implements ThemeRepository {
  @override
  /// Writes true if the theme is light, false if it is dark
  Future<void> saveThemeMode(ThemeMode themeMode) async {
    LocalStorageService.setBool(
      LocalStorageKeys.themeMode,
      themeMode == ThemeMode.light,
    );
  }

  @override
  ThemeMode loadThemeMode() {
    final hasSavedThemeMode = LocalStorageService.getBool(
      LocalStorageKeys.themeMode,
    );

    // If theres no saved theme, we need to check the platform brightness
    if (hasSavedThemeMode == null) {
      final brightness =
          SchedulerBinding.instance.platformDispatcher.platformBrightness;
      final isDarkMode = brightness == Brightness.dark;

      return isDarkMode ? ThemeMode.dark : ThemeMode.light;
    }

    // if it has (non null), we just check if is true (light) or false (dark)
    return hasSavedThemeMode ? ThemeMode.light : ThemeMode.dark;
  }
}
