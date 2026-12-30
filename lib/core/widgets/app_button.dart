import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    required this.textStyle,
    this.borderRadius = 12,
    this.width,
    this.height = 50,
    this.icon,
    this.iconSpacing = 14,
  });

  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final TextStyle textStyle;
  final double borderRadius;
  final double? width;
  final double height;
  final Widget? icon;
  final double iconSpacing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width?.w,
      height: height.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[icon!, SizedBox(width: iconSpacing)],
            Flexible(
              child: Text(text, style: textStyle, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}
