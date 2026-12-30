import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:byte_boutique/core/widgets/nav_items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SizedBox(
        height: 106.h,
        child: Stack(
          children: [
            const Positioned.fill(
              child: CustomPaint(painter: _NavBarPainter()),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 17.h,
              child: Row(
                children: [
                  _item(0),
                  _item(1),
                  SizedBox(width: 105.w),
                  _item(3),
                  _item(4),
                ],
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: SizedBox.square(
                dimension: 56.w,
                child: FloatingActionButton(
                  heroTag: 'cart',
                  shape: const CircleBorder(),
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  onPressed: () => onTap(cartIndex),
                  child: AppIcon(
                    navItems[cartIndex].icon,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(int index) {
    final item = navItems[index];
    return Expanded(
      child: IconButton(
        tooltip: item.label,
        onPressed: () => onTap(index),
        icon: AppIcon(
          item.icon,
          color:
              index == currentIndex ? AppColors.primary : AppColors.blueGrey,
        ),
      ),
    );
  }
}

class _NavBarPainter extends CustomPainter {
  const _NavBarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final unit = size.height / 106;
    final path = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(w * 0.04, 22 * unit, w * 0.38, 28 * unit)
      ..cubicTo(w * 0.40, 30 * unit, w * 0.40, 68 * unit, w * 0.5, 68 * unit)
      ..cubicTo(w * 0.60, 68 * unit, w * 0.60, 30 * unit, w * 0.62, 28 * unit)
      ..quadraticBezierTo(w * 0.96, 22 * unit, w, 0)
      ..lineTo(w, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      path.shift(const Offset(-1.5, 0)),
      Paint()
        ..color = AppColors.navShadow
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
    );
    canvas.drawPath(path, Paint()..color = AppColors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}