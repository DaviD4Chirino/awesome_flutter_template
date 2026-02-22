import 'package:awesome_flutter_template/common/repositories/local_storage/language_local_storage_repository.dart';
import 'package:awesome_flutter_template/i18n/gen/strings.g.dart';
import 'package:awesome_flutter_template/main_app.dart';
import 'package:awesome_flutter_template/common/services/local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final languageRepository = LanguageLocalStorageRepository();

  await initializations();
  String storedLocale = languageRepository
      .loadLocale()
      .toLanguageTag(); // your logic here
  LocaleSettings.setLocaleRaw(storedLocale);

  runApp(
    ProviderScope(child: TranslationProvider(child: MainApp())),
  );
}

Future<List<void>> initializations() async {
  return Future.wait([LocalStorageService.init()]);
}
