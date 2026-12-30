import 'package:flutter/material.dart';

import 'package:byte_boutique/core/utils/app_colors.dart';

class AppSnackBar {
  AppSnackBar._();

  static void show({
    required BuildContext context,
    required String message,
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: backgroundColor ?? AppColors.darkGrey,
          duration: duration,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  static void showSuccess({
    required BuildContext context,
    required String message,
  }) {
    show(
      context: context,
      message: message,
      backgroundColor: AppColors.primary,
    );
  }

  static void showError({
    required BuildContext context,
    required String message,
  }) {
    show(context: context, message: message, backgroundColor: AppColors.error);
  }

  static void showWarning({
    required BuildContext context,
    required String message,
  }) {
    show(context: context, message: message, backgroundColor: Colors.orange);
  }

  static void showInfo({
    required BuildContext context,
    required String message,
  }) {
    show(context: context, message: message, backgroundColor: AppColors.navy);
  }
}
