import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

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

class LocaleConverter implements JsonConverter<Locale, dynamic> {
  const LocaleConverter();

  @override
  Locale fromJson(dynamic json) => localeFromJson(json);

  @override
  dynamic toJson(Locale locale) => localeToJson(locale);
}

Map<String, String?> localeToJson(Locale locale) {
  return {
    'languageCode': locale.languageCode,
    'countryCode': locale.countryCode ?? '',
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
