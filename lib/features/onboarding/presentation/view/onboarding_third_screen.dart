import 'package:byte_boutique/core/layout/responsive_utils.dart';
import 'package:byte_boutique/core/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';

import '../widgets/onboarding_indicator.dart';
import '../widgets/onboarding_page.dart';

class OnboardingThirdScreen extends StatelessWidget {
  const OnboardingThirdScreen({super.key, this.onNext});

  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final screenHeight = ResponsiveUtils.screenHeight(context);
    final heightFactor = (screenHeight / 812).clamp(0.0, 1.0);
    final topSpacing = 328.h * heightFactor;

    return OnboardingPage(
      decorations: [
        Positioned(
          top: 108.h,
          left: 52.w,
          child: Opacity(
            opacity: 0.7,
            child: Image.asset(
              AppImages.onboardingDoodle2,
              width: 77.w,
              height: 77.h,
              fit: BoxFit.fill,
            ),
          ),
        ),
      ],

      content: Column(
        children: [
          SizedBox(height: topSpacing),

          Text(
            'You Have The\nPower To',
            textAlign: TextAlign.center,
            style: TextStyles.bold34,
          ),

          SizedBox(height: 75.h * heightFactor),

          Text(
            'There Are Many Beautiful And Attractive\nPlants To Your Room',
            textAlign: TextAlign.center,
            style: TextStyles.regular16,
          ),

          SizedBox(height: 75.h * heightFactor),

          const OnboardingIndicator(currentIndex: 2),
        ],
      ),

      buttonText: 'Next',
      onPressed:
          onNext ??
          () {
            Navigator.pushReplacementNamed(context, Routes.signIn);
          },
    );
  }
}
