import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

String translateWithCode(String key, {String code = "en"}) {
  return Localizations.instance.translate(
    key,
    args: null,
    locale: Locale(code),
  );
}

Future<void> readJson() async {
  final String response = await rootBundle.loadString(
    'assets/sample.json',
  );
  final data = await json.decode(response);
  // ...
}
