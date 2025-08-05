import 'package:awesome_flutter_template/l10n/app_localizations.dart';
import 'package:awesome_flutter_template/providers/translation.dart';
import 'package:awesome_flutter_template/tokens/app/app_routes.dart';
import 'package:awesome_flutter_template/tokens/app/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class MainApp extends ConsumerWidget {
  const MainApp({super.key});
  static final enLocale = AppLocalizations.supportedLocales
      .firstWhere((element) => element.toLanguageTag() == 'en');
  static final systemLocale = AppLocalizations.supportedLocales
      .firstWhere((element) => element.toLanguageTag() == 'es');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(translationProvider);

    return MaterialApp(
      localizationsDelegates:
          AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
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
