import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppIconContainer extends StatelessWidget {
  const AppIconContainer({
    super.key,
    required this.icon,
    required this.backgroundColor,
    this.iconColor,
    this.size = 44,
    this.borderRadius = 40,
    this.padding = 15,
    this.onTap,
  });

  final Widget icon;
  final Color backgroundColor;
  final Color? iconColor;
  final double size;
  final double borderRadius;
  final double padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius.r),
        onTap: onTap,
        child: SizedBox(
          width: size.w,
          height: size.h,
          child: Padding(
            padding: EdgeInsets.all(padding.w),
            child: Center(
              child: IconTheme(
                data: IconThemeData(color: iconColor),
                child: icon,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
