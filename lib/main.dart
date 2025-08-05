import 'package:awesome_flutter_template/l10n/app_localizations.dart';
import 'package:awesome_flutter_template/tokens/app/app_routes.dart';
import 'package:awesome_flutter_template/tokens/app/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  static final enLocale = AppLocalizations.supportedLocales
      .firstWhere((element) => element.toLanguageTag() == 'en');
  static final systemLocale = AppLocalizations.supportedLocales
      .firstWhere((element) => element.toLanguageTag() == 'es');
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates:
          AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: enLocale,
      title: "Awesome Flutter Template",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.initial,
      routes: AppRoutes.routes,
    );
  }
}
