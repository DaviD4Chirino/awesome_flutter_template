import 'package:awesome_flutter_template/modules/home/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Awesome Flutter Template",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
