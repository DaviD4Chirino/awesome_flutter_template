import 'package:awesome_flutter_template/i18n/gen/strings.g.dart';
import 'package:awesome_flutter_template/features/settings/modules/language_setting/view/language_selector_alert_molecule.dart';
import 'package:awesome_flutter_template/tokens/utils/atoms/locale_code_atom.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LanguageSwitcher extends HookConsumerWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var t = strings.modules.settings;
    return ListTile(
      title: Text(t.languageSwitcher.title),
      leading: const Icon(Icons.translate),
      trailing: LocaleCodeAtom(
        TranslationProvider.of(
          context,
        ).flutterLocale.toLanguageTag(),
      ),
      subtitle: Text(t.languageSwitcher.subtitle),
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
