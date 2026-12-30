import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SummerBanner extends StatelessWidget {
  const SummerBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 335 / 95,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSize.radius.r),
        ),
        child: Stack(
          children: [
            _part('summer_sale_frame.png', const Alignment(-0.85, 0), 0.5, 0.75),
            _part('new_logo.png', const Alignment(0.3, -0.4), 0.1, 0.35),
            _part('coding_tshirt.png', const Alignment(0.85, 0), 0.28, 0.95),
          ],
        ),
      ),
    );
  }

  Widget _part(String file, Alignment position, double width, double height) {
    return Align(
      alignment: position,
      child: FractionallySizedBox(
        widthFactor: width,
        heightFactor: height,
        child: AppImage('${AppImages.root}$file'),
      ),
    );
  }
}
