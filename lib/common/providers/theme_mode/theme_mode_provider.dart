import 'package:awesome_flutter_template/common/repositories/local_storage/theme_local_storage_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'gen/theme_mode_provider.g.dart';

@Riverpod(keepAlive: true)
class ThemeModeNotifier extends _$ThemeModeNotifier {
  final themeRepository = ThemeLocalStorageRepository();

  @override
  ThemeMode build() => themeRepository.loadThemeMode();

  void setThemeMode(bool lightMode) {
    if (lightMode) {
      setLight();
      return;
    }
    setDark();
  }

  void setDark() {
    state = ThemeMode.dark;
    _setStatusBarColor();
    themeRepository.saveThemeMode(state);
  }

  void setLight() {
    state = ThemeMode.light;
    _setStatusBarColor();
    themeRepository.saveThemeMode(state);
  }

  void _setStatusBarColor() {
    SystemUiOverlayStyle brightness =
        state == ThemeMode.light || state == ThemeMode.system
        ? SystemUiOverlayStyle.dark
        : SystemUiOverlayStyle.light;

    SystemChrome.setSystemUIOverlayStyle(brightness);
  }
}
