import 'package:flutter/material.dart';

import 'responsive_breakpoints.dart';

class ResponsiveUtils {
  ResponsiveUtils._();

  static double screenWidth(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  static double screenHeight(BuildContext context) {
    return MediaQuery.sizeOf(context).height;
  }

  static bool isMobile(BuildContext context) {
    return screenWidth(context) < ResponsiveBreakpoints.mobile;
  }

  static bool isTablet(BuildContext context) {
    final width = screenWidth(context);

    return width >= ResponsiveBreakpoints.mobile &&
        width < ResponsiveBreakpoints.tablet;
  }

  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= ResponsiveBreakpoints.tablet;
  }
}
