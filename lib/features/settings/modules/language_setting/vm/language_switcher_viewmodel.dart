import 'package:awesome_flutter_template/common/repositories/local_storage/language_local_storage_repository.dart';
import 'package:awesome_flutter_template/features/settings/modules/language_setting/model/language_setting_model.dart';
import 'package:awesome_flutter_template/i18n/gen/strings.g.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localized_locales/flutter_localized_locales.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'gen/language_switcher_viewmodel.g.dart';

@riverpod
class LanguageSwitcherViewmodel
    extends _$LanguageSwitcherViewmodel {
  final languageRepository = LanguageLocalStorageRepository();

  @override
  LanguageSettingModel build() {
    return LanguageSettingModel(
      supportedLocales: AppLocaleUtils.supportedLocales.toList(),
      currentLocale: languageRepository
          .loadLocale()
          .toLanguageTag(),
    );
  }

  String getNativeLocaleName(String languageTag) {
    return LocaleNamesLocalizationsDelegate
            .nativeLocaleNames[languageTag]
            ?.capitalize ??
        languageTag;
  }

  String getLocalizedName(
    String languageTag,
    BuildContext context,
  ) {
    return LocaleNames.of(
          context,
        )?.nameOf(languageTag)?.capitalize ??
        languageTag;
  }

  Future<void> changeLocale(Locale locale) async {
    LocaleSettings.setLocaleRaw(locale.toLanguageTag());
    languageRepository.saveLocale(locale);

    state = state.copyWith(
      currentLocale: locale.toLanguageTag(),
    );
  }
}
