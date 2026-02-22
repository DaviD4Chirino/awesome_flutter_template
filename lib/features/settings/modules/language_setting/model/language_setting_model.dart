import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'gen/language_setting_model.freezed.dart';
part 'gen/language_setting_model.g.dart';

@freezed
abstract class LanguageSettingModel with _$LanguageSettingModel {
  factory LanguageSettingModel({
    @LocaleListConverter()
    required List<Locale> supportedLocales,
    required String currentLocale,
  }) = _LanguageSettingModel;

  factory LanguageSettingModel.fromJson(
    Map<String, dynamic> json,
  ) => _$LanguageSettingModelFromJson(json);
}

class LocaleListConverter
    implements JsonConverter<List<Locale>, List<dynamic>> {
  const LocaleListConverter();

  @override
  List<Locale> fromJson(List<dynamic> json) =>
      json.map(localeFromJson).toList();

  @override
  List<dynamic> toJson(List<Locale> locales) =>
      locales.map(localeToJson).toList();
}

Map<String, String?> localeToJson(dynamic locale) {
  return {
    'languageCode': locale.languageCode,
    'countryCode': locale.countryCode,
  };
}

Locale localeFromJson(dynamic locale) {
  if (locale is Map<String, dynamic>) {
    final languageCode = locale['languageCode'] as String?;
    final countryCode = locale['countryCode'] as String?;
    if (languageCode != null && countryCode != null) {
      return Locale(languageCode, countryCode);
    } else if (languageCode != null) {
      return Locale(languageCode);
    }
    return Locale('');
  } else {
    return Locale('');
  }
}
