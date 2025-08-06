import 'dart:io';

import 'package:awesome_flutter_template/l10n/app_localizations.dart';
import 'package:awesome_flutter_template/tokens/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'translation.g.dart';

@Riverpod(keepAlive: true)
class TranslationNotifier extends _$TranslationNotifier {
  @override
  Locale build() {
    /// Get the language code from the device
    return AppLocalizations.supportedLocales.firstWhere(
      (element) =>
          element.toLanguageTag() == Platform.localeName,
      orElse: () => AppLocalizations.supportedLocales.first,
    );
  }

  Future<void> init() async {
    String? savedCode = await LocalStorage.getString("language");
    // Presumably, the build makes sure its not null
    if (savedCode == null) {
      state = AppLocalizations.supportedLocales.firstWhere(
        (element) => element.toLanguageTag() == 'en',
        orElse: () => AppLocalizations.supportedLocales.first,
      );
      return;
    }
    translate(savedCode);
  }

  void translate(String code) {
    final locale = AppLocalizations.supportedLocales.firstWhere(
      (element) => element.toLanguageTag() == code,
      orElse: () => AppLocalizations.supportedLocales.first,
    );
    saveLanguageCode(locale.languageCode);
    state = locale;
  }

  Future saveLanguageCode(String code) async {
    return LocalStorage.setString("language", code);
  }

  Future<String?> getLanguageCode() {
    return LocalStorage.getString("language");
  }
}
