import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:byte_boutique/core/widgets/app_icon_container.dart';

class CircleButton extends StatelessWidget {
  final String icon;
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
                 AppIconContainer(
            backgroundColor: color,
            size: size,
            padding: 0,
            onTap: onTap,
            icon: AppIcon(icon, size: 22, color: iconColor),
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
    Widget error(BuildContext , Object , StackTrace ) =>
        const Icon(Icons.image_not_supported_outlined);

    if (path.startsWith('http')) {
      return Image.network(
        path,
        fit: BoxFit.contain,
        errorBuilder: error,
       // webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      );
    }
    return Image.asset(path, fit: BoxFit.contain, errorBuilder: error);
  }
  
}
class AppIcon extends StatelessWidget {
  final String path;
  final double size;
  final Color? color;

  const AppIcon(this.path, {super.key, this.size = 24, this.color});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      path,
      width: size.r,
      height: size.r,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color!, BlendMode.srcIn),
    );
  }
}