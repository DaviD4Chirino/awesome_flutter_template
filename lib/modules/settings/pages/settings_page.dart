import 'package:awesome_flutter_template/extensions/double_extensions/sized_box_extension.dart';
import 'package:awesome_flutter_template/l10n/app_localizations.dart';
import 'package:awesome_flutter_template/modules/settings/pages/atoms/language_switcher_atom.dart';
import 'package:awesome_flutter_template/modules/settings/pages/atoms/theme_mode_switch_atom.dart';
import 'package:awesome_flutter_template/tokens/app/app_sizing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    var t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(t.settingsTitle)),
      body: ListView(
        children: [
          AppSizing.xxl.sizedBoxH,
          SvgPicture.asset(
            "assets/icons/logo/logo.svg",
            width: AppSizing.xxxl,
            height: AppSizing.xxxl,
          ),
          AppSizing.xxl.sizedBoxH,
          Divider(),
          ThemeModeSwitchAtom(),
          LanguageSwitcherAtom(),
        ],
      ),
    );
  }
}
