// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader{
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String,dynamic> _en = {
  "name": "English",
  "settings": {
    "languageSwitcher": {
      "title": "Change the language",
      "subtitle": "Select the language you want to use"
    }
  }
};
static const Map<String,dynamic> _es = {
  "name": "Español",
  "settings": {
    "languageSwitcher": {
      "title": "Cambiar idioma",
      "subtitle": "Seleccione el idioma que desea usar"
    }
  }
};
static const Map<String, Map<String,dynamic>> mapLocales = {"en": _en, "es": _es};
}
