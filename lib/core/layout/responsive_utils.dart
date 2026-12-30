import 'package:flutter/material.dart';

class ResponsiveUtils {
  ResponsiveUtils._();

  static double screenWidth(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  static double screenHeight(BuildContext context) {
    return MediaQuery.sizeOf(context).height;
  }
}
