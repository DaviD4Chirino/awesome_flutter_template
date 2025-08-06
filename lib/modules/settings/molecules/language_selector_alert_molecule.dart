import 'package:awesome_flutter_template/l10n/app_localizations.dart';
import 'package:awesome_flutter_template/providers/translation.dart';
import 'package:awesome_flutter_template/tokens/utils/atoms/locale_code_atom.dart';
import 'package:awesome_flutter_template/tokens/utils/atoms/localized.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LanguageSelectorAlertMolecule extends HookConsumerWidget {
  const LanguageSelectorAlertMolecule({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final translationNotifier =
        ref.read(translationNotifierProvider.notifier);
    final locale = ref.watch(translationNotifierProvider);

    return AlertDialog(
      title: Text(
        AppLocalizations.of(context).languageSelectorTitle,
      ),
      content: ListView.builder(
        shrinkWrap: true,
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
            leading:
                LocaleCodeAtom(currentLocale.toLanguageTag()),
            title: Localized(
              locale: currentLocale,
              builder: (context) => Text(
                AppLocalizations.of(context).languageTitle,
              ),
            ),
            onTap: onTap,
          );
        },
      ),
    );
  }

  Localizations title(
    BuildContext context,
    Locale currentLocale,
  ) {
    return Localizations.override(
      context: context,
      locale: currentLocale,
      child: Builder(
        builder: (context) {
          return Text(
            AppLocalizations.of(context).languageTitle,
          );
        },
      ),
    );
  }
}
