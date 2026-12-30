import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  final Color iconColor;
  final bool showDot;
  final double size;

  const CircleButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.color = AppColors.white,
    this.iconColor = AppColors.darkGrey,
    this.showDot = false,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size.w,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Material(
            color: color,
            shape: const CircleBorder(),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(icon, size: 22.r, color: iconColor),
              onPressed: onTap,
            ),
          ),
                   if (showDot)
            Positioned(
              top: 5.r,
              right: 9.r,
              child: CircleAvatar(radius: 4.r, backgroundColor: AppColors.red),
            ),
        ],
      ),
    );
  }
}

class AppImage extends StatelessWidget {
  final String path;

  const AppImage(this.path, {super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      fit: BoxFit.contain,
      errorBuilder: (context, error, _) => const Center(
        child: Icon(Icons.image_outlined, color: AppColors.blueGrey),
      ),
    );
  }
}
