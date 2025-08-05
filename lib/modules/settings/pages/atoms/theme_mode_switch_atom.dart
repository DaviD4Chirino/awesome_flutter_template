import 'package:flutter/material.dart';

class ThemeModeSwitchAtom extends StatelessWidget {
  const ThemeModeSwitchAtom({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: const Text("Theme mode"),
      leading: const Icon(Icons.dark_mode),
      trailing: Switch(value: false, onChanged: (value) {}),
    );
  }
}
