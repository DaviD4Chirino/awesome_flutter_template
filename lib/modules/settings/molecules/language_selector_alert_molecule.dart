import 'package:flutter/material.dart';

class LanguageSelectorAlertMolecule extends StatelessWidget {
  const LanguageSelectorAlertMolecule({super.key});
  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      title: Text("translate()"),
      children: [],
      /*
      localizationDelegate.supportedLocales.map((
        locale,
      ) {
        localizationDelegate.changeLocale(locale);
        var languageTag = locale.toLanguageTag();
        return ListTile(
          onTap: () async {
            changeLocale(context, languageTag);
          },
          leading: LocaleCodeAtom(languageTag),
          title: Localized(
            locale: locale,
            delegates: [localizationDelegate],
            builder: (context2) {
              var localizationDelegate = LocalizedApp.of(
                context2,
              ).delegate;
              return Text(
                translate("title"),
                locale: localizationDelegate.currentLocale,
              );
            },
          ),
        );
      }).toList(), */

      /* [
        ListTile(
          leading: LocaleCodeAtom("en"),
          title: Text(translate("languages.en")),
          onTap: () async {
            changeLocale(context, "en");
          },
        ),
        ListTile(
          leading: LocaleCodeAtom("es"),
          title: Text(translate("languages.es")),
          onTap: () async {
            changeLocale(context, "es");
          },
        ),
      ], */

      /* localizationDelegate.supportedLocales.map((
        locale,
      ) {
        void onTap() async {
          await localizationDelegate.changeLocale(locale);
          Navigator.of(context).pop();
        }

        return ListTile(
          selected:
              locale.toLanguageTag() ==
              localizationDelegate.currentLocale.toLanguageTag(),
          leading: LocaleCodeAtom(locale.toLanguageTag()),
          title: Text(
            translate(
              "languages.${locale.toLanguageTag().split("_").first}",
            ),
          ),

          onTap: onTap,
        );
      }).toList(),
    ) */
    );
  }
}
