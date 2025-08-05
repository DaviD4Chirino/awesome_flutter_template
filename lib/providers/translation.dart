import 'package:awesome_flutter_template/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'translation.g.dart';

@Riverpod(keepAlive: true)
class Translation extends _$Translation {
  void translate(String code) {
    final locale = AppLocalizations.supportedLocales.firstWhere(
      (element) => element.toLanguageTag() == code,
      orElse: () => AppLocalizations.supportedLocales.first,
    );
    state = locale;
  }

  @override
  Locale build() {
    return AppLocalizations.supportedLocales.firstWhere(
      (element) => element.toLanguageTag() == 'en',
      orElse: () => AppLocalizations.supportedLocales.first,
    );
  }
}
