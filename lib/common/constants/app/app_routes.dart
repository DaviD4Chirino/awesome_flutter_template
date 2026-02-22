import 'package:awesome_flutter_template/features/home/pages/home_page.dart';
import 'package:awesome_flutter_template/features/settings/pages/settings_page.dart';
import 'package:flutter/material.dart';

abstract class AppRoutes {
  static final String home = "/home";
  static final String settings = "/settings";
  static final String initial = home;

  static final Map<String, Widget Function(BuildContext)>
  routes = {
    home: (context) => HomePage(),
    settings: (context) => SettingsPage(),
  };
}
