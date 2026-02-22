import 'package:awesome_flutter_template/common/repositories/local_storage/language_local_storage_repository.dart';
import 'package:awesome_flutter_template/i18n/gen/strings.g.dart';
import 'package:awesome_flutter_template/features/settings/modules/language_setting/view/language_selector_alert_molecule.dart';
import 'package:awesome_flutter_template/common/widgets/locale/locale_code_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class LanguageSwitcher extends HookWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    var t = strings.modules.settings;
    final languageRepository = LanguageLocalStorageRepository();

    return ListTile(
      title: Text(t.languageSwitcher.title),
      leading: const Icon(Icons.translate),
      trailing: LocaleCodeText(
        languageRepository.loadLocale().toLanguageTag(),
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
