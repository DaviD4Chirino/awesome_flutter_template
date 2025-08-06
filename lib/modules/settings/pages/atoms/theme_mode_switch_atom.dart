import 'package:awesome_flutter_template/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ThemeModeSwitchAtom extends StatelessWidget {
  const ThemeModeSwitchAtom({super.key});

  @override
  Widget build(BuildContext context) {
    var t = AppLocalizations.of(context);
    return ListTile(
      title: Text(t.themeModeTitle),
      leading: const Icon(Icons.dark_mode),
      trailing: Switch(value: false, onChanged: (value) {}),
    );
  }
}
