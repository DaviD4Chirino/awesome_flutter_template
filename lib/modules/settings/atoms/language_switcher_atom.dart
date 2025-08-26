import 'package:awesome_flutter_template/modules/settings/molecules/language_selector_alert_molecule.dart';
import 'package:awesome_flutter_template/tokens/utils/atoms/locale_code_atom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LanguageSwitcherAtom extends HookConsumerWidget {
  const LanguageSwitcherAtom({super.key});
  /* @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container();
  } */

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var localizationDelegate = LocalizedApp.of(context).delegate;

    return ListTile(
      title: Text(translate("settings.languageSwitcher.title")),
      leading: const Icon(Icons.translate),
      trailing: LocaleCodeAtom(
        localizationDelegate.currentLocale.toLanguageTag(),
      ),
      subtitle: Text(
        translate("settings.languageSwitcher.subtitle"),
      ),
      onTap: () {
        showDialog(
          context: context,
          builder: (context) =>
              const LanguageSelectorAlertMolecule(),
        );
      },
    );
  }
}
