import 'package:awesome_flutter_template/l10n/app_localizations.dart';
import 'package:awesome_flutter_template/providers/translation.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LanguageSelectorAlertMolecule extends HookConsumerWidget {
  const LanguageSelectorAlertMolecule({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final translationNotifier =
        ref.read(translationProvider.notifier);
    final locale = ref.watch(translationProvider);

    return AlertDialog(
      title: const Text("Select language"),
      content: ListView.builder(
        itemCount: AppLocalizations.supportedLocales.length,
        itemBuilder: (context, index) {
          final currentLocale =
              AppLocalizations.supportedLocales[index];

          void onTap() {
            translationNotifier
                .translate(currentLocale.toLanguageTag());
            Navigator.of(context).pop();
          }

          return ListTile(
            selected: currentLocale == locale,
            leading: leading(context, currentLocale),
            title: title(context, currentLocale),
            onTap: onTap,
          );
        },
      ),
    );
  }

  Text leading(
    BuildContext context,
    Locale currentLocale,
  ) {
    final ThemeData theme = Theme.of(context);
    return Text(
      currentLocale.toLanguageTag().toUpperCase(),
      style: TextStyle(
        fontSize: theme.textTheme.bodyLarge?.fontSize,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Localizations title(
      BuildContext context, Locale currentLocale) {
    return Localizations.override(
      context: context,
      locale: currentLocale,
      child: Builder(
        builder: (context) {
          return Text(
            AppLocalizations.of(context).homeTitle,
          );
        },
      ),
    );
  }
}
