import 'package:awesome_flutter_template/common/widgets/logo/logo.dart';
import 'package:awesome_flutter_template/common/widgets/orientation_builder/responsive_orientation_widget.dart';
import 'package:awesome_flutter_template/i18n/gen/strings.g.dart';
import 'package:awesome_flutter_template/features/settings/modules/language_setting/view/language_switcher.dart';
import 'package:awesome_flutter_template/modules/settings/atoms/theme_mode_switch_atom.dart';
import 'package:awesome_flutter_template/common/constants/app/app_sizing.dart';
import 'package:awesome_flutter_template/common/constants/app/app_spacing.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  final List<Widget> options = const [
    ThemeModeSwitchAtom(),
    LanguageSwitcher(),
  ];

  @override
  Widget build(BuildContext context) {
    var t = strings.modules.settings;

    return Scaffold(
      appBar: AppBar(title: Text(t.title)),
      body: ResponsiveOrientationWidget(
        portraitWidget: PortraitView(options: options),
        landscapeWidget: LandscapeView(options: options),
      ),
    );
  }
}

class LandscapeView extends StatelessWidget {
  const LandscapeView({super.key, required this.options});

  final List<Widget> options;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: AppSpacing.sm,
        children: [
          Expanded(
            child: Logo.extended(
              fit: BoxFit.contain,
              width: AppSizing.xl,
              height: AppSizing.xl,
            ),
          ),
          VerticalDivider(endIndent: 0),
          Expanded(child: ListView(children: options)),
        ],
      ),
    );
  }
}

class PortraitView extends StatelessWidget {
  const PortraitView({super.key, required this.options});
  final List<Widget> options;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Logo.extended(
            fit: BoxFit.contain,
            width: AppSizing.xl,
            height: AppSizing.xl,
          ),
        ),
        Divider(),
        ...options,
      ],
    );
  }
}
