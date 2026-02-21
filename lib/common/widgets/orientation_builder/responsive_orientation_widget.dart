import 'package:flutter/material.dart';

class ResponsiveOrientationWidget extends StatelessWidget {
  const ResponsiveOrientationWidget({
    super.key,
    required this.portraitWidget,
    required this.landscapeWidget,
  });

  final Widget portraitWidget;
  final Widget landscapeWidget;

  @override
  Widget build(BuildContext context) {
    var isPortrait =
        MediaQuery.of(context).orientation ==
        Orientation.portrait;
    return isPortrait ? portraitWidget : landscapeWidget;
  }
}
