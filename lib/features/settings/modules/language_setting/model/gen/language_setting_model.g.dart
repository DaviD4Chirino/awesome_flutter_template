// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../language_setting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LanguageSettingModel _$LanguageSettingModelFromJson(
  Map<String, dynamic> json,
) => _LanguageSettingModel(
  supportedLocales: const LocaleListConverter().fromJson(
    json['supportedLocales'] as List,
  ),
);

Map<String, dynamic> _$LanguageSettingModelToJson(
  _LanguageSettingModel instance,
) => <String, dynamic>{
  'supportedLocales': const LocaleListConverter().toJson(
    instance.supportedLocales,
  ),
};
