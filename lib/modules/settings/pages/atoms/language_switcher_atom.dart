import 'package:awesome_flutter_template/modules/settings/molecules/language_selector_alert_molecule.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LanguageSwitcherAtom extends HookConsumerWidget {
  const LanguageSwitcherAtom({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      title: const Text("Language"),
      leading: const Icon(Icons.translate),
      trailing: const Icon(Icons.arrow_right),
      subtitle: const Text("Switch languages"),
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
