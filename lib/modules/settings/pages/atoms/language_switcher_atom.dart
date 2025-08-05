import 'package:flutter/material.dart';

class LanguageSwitcherAtom extends StatelessWidget {
  const LanguageSwitcherAtom({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: const Text("Language"),
      leading: const Icon(Icons.translate),
      trailing: const Icon(Icons.arrow_right),
      subtitle: const Text("Switch languages"),
      onTap: () {},
    );
  }
}
