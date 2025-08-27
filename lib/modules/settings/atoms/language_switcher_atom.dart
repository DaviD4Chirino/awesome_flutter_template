import 'package:awesome_flutter_template/modules/settings/molecules/language_selector_alert_molecule.dart';
import 'package:awesome_flutter_template/tokens/utils/atoms/locale_code_atom.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LanguageSwitcherAtom extends HookConsumerWidget {
  const LanguageSwitcherAtom({super.key});

  /* @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container();
  } */

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      title: Text("settings.languageSwitcher.title").tr(),
      leading: const Icon(Icons.translate),
      trailing: LocaleCodeAtom(context.locale.toLanguageTag()),
      subtitle: Text(context.tr("name")),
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
