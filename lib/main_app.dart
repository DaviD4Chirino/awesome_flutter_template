import 'package:awesome_flutter_template/common/providers/language/language_provider.dart';
import 'package:awesome_flutter_template/common/providers/theme_mode/theme_mode_provider.dart';
import 'package:awesome_flutter_template/common/settings/scroll_behavior.dart';
import 'package:awesome_flutter_template/i18n/gen/strings.g.dart';
import 'package:awesome_flutter_template/common/constants/app/app_routes.dart';
import 'package:awesome_flutter_template/common/constants/app/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:layout/layout.dart';

class MainApp extends ConsumerWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final language = ref.watch(languageProvider);
    return Layout(
      child: MaterialApp(
        title: "Awesome Flutter Template",
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeMode,
        initialRoute: AppRoutes.initial,
        routes: AppRoutes.routes,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        locale: Locale(language.currentLocale),
        supportedLocales: AppLocaleUtils.supportedLocales,

        scrollBehavior: const CustomScrollBehavior(),
      ),
    );
  }
}
