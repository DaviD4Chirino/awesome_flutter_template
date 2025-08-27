import 'package:awesome_flutter_template/i18n/strings.g.dart';
import 'package:awesome_flutter_template/tokens/utils/atoms/locale_code_atom.dart';
import 'package:flutter/material.dart';

class LanguageSelectorAlertMolecule extends StatelessWidget {
  const LanguageSelectorAlertMolecule({super.key});
  @override
  Widget build(BuildContext context) {
    var t = strings.settings.languageSwitcher;
    return SimpleDialog(
      title: Text(t.title),
      children: AppLocaleUtils.supportedLocales.map((locale) {
        var languageTag = locale.toLanguageTag();

        return ListTile(
          onTap: () async {
            LocaleSettings.setLocaleRaw(languageTag);
          },
          leading: LocaleCodeAtom(languageTag),
          title: Text(strings.name),
        );
      }).toList(),
    );
  }
}
