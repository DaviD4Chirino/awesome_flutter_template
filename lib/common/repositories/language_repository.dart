import 'package:flutter/material.dart';

abstract class LanguageRepository {
  Future<void> saveLocale(Locale locale);
  Locale? loadLocale();
}
