import 'dart:io';

import 'package:awesome_flutter_template/common/repositories/language_repository.dart';
import 'package:awesome_flutter_template/common/services/local_storage_service.dart';
import 'package:awesome_flutter_template/tokens/utils/modules/local_storage/models/local_storage_keys.dart';
import 'package:flutter/material.dart';

class LanguageLocalStorageRepository
    implements LanguageRepository {
  @override
  Locale loadLocale() {
    return Locale(
      LocalStorageService.getString(LocalStorageKeys.locale) ??
          Platform.localeName.split(RegExp(r'[_-]')).first,
    );
  }

  @override
  Future<bool> saveLocale(Locale locale) async {
    return LocalStorageService.setString(
      LocalStorageKeys.locale,
      locale.toLanguageTag(),
    );
  }
}
