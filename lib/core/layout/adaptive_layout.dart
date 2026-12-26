import 'package:flutter/material.dart';

import 'responsive_utils.dart';

class AdaptiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  const AdaptiveLayout({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    if (ResponsiveUtils.isDesktop(context)) {
      return desktop;
    }

    if (ResponsiveUtils.isTablet(context)) {
      return tablet;
    }

    return mobile;
  }
}
