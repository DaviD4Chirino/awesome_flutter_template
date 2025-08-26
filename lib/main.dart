import 'dart:io';

import 'package:awesome_flutter_template/main_app.dart';
import 'package:awesome_flutter_template/tokens/utils/modules/local_storage/models/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var delegate = await LocalizationDelegate.create(
    /// In my case should be Spanish
    /// apparently not
    fallbackLocale: Platform.localeName.split("_").first,
    supportedLocales: ["en", "es"],
  );

  await initializations();
  runApp(
    ProviderScope(child: LocalizedApp(delegate, MainApp())),
  );
}

Future<List<void>> initializations() async {
  return Future.wait([LocalStorage.init()]);
}
