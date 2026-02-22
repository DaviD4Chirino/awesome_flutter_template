import 'package:awesome_flutter_template/features/settings/modules/language_setting/vm/language_switcher_viewmodel.dart';
import 'package:awesome_flutter_template/i18n/gen/strings.g.dart';
import 'package:awesome_flutter_template/common/widgets/locale/locale_code_text.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LanguageSelectorAlertMolecule extends ConsumerWidget {
  const LanguageSelectorAlertMolecule({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = strings.modules.settings;
    final vm = ref.read(
      languageSwitcherViewmodelProvider.notifier,
    );
    final model = ref.watch(languageSwitcherViewmodelProvider);

    return SimpleDialog(
      title: Text(t.title),
      children: model.supportedLocales.map((locale) {
        final languageTag = locale.toLanguageTag();

        final nativeLocaleName = vm.getNativeLocaleName(
          languageTag,
        );

        final localizedName = vm.getLocalizedName(
          languageTag,
          context,
        );

        return ListTile(
          selected:
              languageTag ==
              LocaleSettings.currentLocale.languageCode,

          onTap: () async {
            await vm.changeLocale(locale);
            if (!context.mounted) return;
            Navigator.of(context).pop();
          },
          leading: LocaleCodeText(languageTag),
          title: Text("$nativeLocaleName ($localizedName)"),
        );
      }).toList(),
    );
  }
}
