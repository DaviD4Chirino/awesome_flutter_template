import 'package:awesome_flutter_template/i18n/codegen_loader.g.dart';
import 'package:awesome_flutter_template/main_app.dart';
import 'package:awesome_flutter_template/tokens/utils/modules/local_storage/models/local_storage.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializations();
  // LocaleSettings.useDeviceLocaleSync(); // set device locale
  await EasyLocalization.ensureInitialized();

  runApp(
    ProviderScope(
      child: EasyLocalization(
        supportedLocales: [Locale('en'), Locale('es')],
        path: 'assets/translations',
        fallbackLocale: Locale('en'),
        assetLoader: CodegenLoader(),

        child: MainApp(),
      ),
    ),
  );
}

Future<List<void>> initializations() async {
  return Future.wait([LocalStorage.init()]);
}
