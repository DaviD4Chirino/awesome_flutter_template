import 'package:awesome_flutter_template/common/services/local_storage_service.dart';
import 'package:awesome_flutter_template/tokens/utils/modules/local_storage/models/local_storage_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'gen/theme_mode_provider.g.dart';

@Riverpod(keepAlive: true)
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  ThemeMode build() {
    if (LocalStorageService.getBool(
          LocalStorageKeys.themeMode,
        ) ==
        null) {
      return SchedulerBinding
                  .instance
                  .platformDispatcher
                  .platformBrightness ==
              Brightness.dark
          ? ThemeMode.dark
          : ThemeMode.light;
    } else {
      return LocalStorageService.getBool(
            LocalStorageKeys.themeMode,
          )!
          ? ThemeMode.light
          : ThemeMode.dark;
    }
  }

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
    LocalStorageService.setBool(
      LocalStorageKeys.themeMode,
      false,
    );
  }

  void setLight() {
    state = ThemeMode.light;
    _setStatusBarColor();
    LocalStorageService.setBool(
      LocalStorageKeys.themeMode,
      true,
    );
  }

  void _setStatusBarColor() {
    SystemUiOverlayStyle brightness =
        state == ThemeMode.light || state == ThemeMode.system
        ? SystemUiOverlayStyle.dark
        : SystemUiOverlayStyle.light;

    SystemChrome.setSystemUIOverlayStyle(brightness);
  }
}
