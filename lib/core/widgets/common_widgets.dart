import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:flutter/material.dart';

class PageWidth extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const PageWidth({
    super.key,
    required this.child,
    this.maxWidth = AppSize.maxContentWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

class CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  final Color iconColor;
  final bool showDot;

  const CircleButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.color = AppColors.white,
    this.iconColor = AppColors.darkGrey,
    this.showDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Material(
          color: color,
          shape: const CircleBorder(),
          child: IconButton(
            icon: Icon(icon, size: 22, color: iconColor),
            onPressed: onTap,
          ),
        ),
        if (showDot)
          const Positioned(
            top: 4,
            right: 6,
            child: CircleAvatar(radius: 4, backgroundColor: AppColors.red),
          ),
      ],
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
      errorBuilder: (_, __, ___) => const Center(
        child: Icon(Icons.image_outlined, color: AppColors.blueGrey),
      ),
    );
  }
}
