import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_button.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.decorations,
    required this.content,
    required this.buttonText,
    required this.onPressed,
  });

  final List<Widget> decorations;
  final Widget content;
  final String buttonText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: Stack(
        children: [
          // Decorative images
          ...decorations,

          // Main content
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSize.paddingHorizontal,
            ),
            child: Column(
              children: [
                Expanded(child: SingleChildScrollView(child: content)),

                AppButton(
                  text: buttonText,
                  onPressed: onPressed,
                  backgroundColor: AppColors.lightGrey,
                  textStyle: TextStyles.semiBold14,
                ),

                SizedBox(height: 36.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
