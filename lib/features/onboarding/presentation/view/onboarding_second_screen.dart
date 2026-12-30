import 'package:byte_boutique/core/layout/responsive_utils.dart';
import 'package:byte_boutique/core/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';

import '../widgets/onboarding_indicator.dart';
import '../widgets/onboarding_page.dart';

class OnboardingSecondScreen extends StatelessWidget {
  const OnboardingSecondScreen({super.key, this.onNext});

  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final screenHeight = ResponsiveUtils.screenHeight(context);

    final heightFactor = (screenHeight / 812).clamp(0.0, 1.0);

    final topSpacing = 328.h * heightFactor;
    final bottomPosition = screenHeight >= 812
        ? 595.51.h
        : (screenHeight - 216.49).h;

    return OnboardingPage(
      decorations: [
        Positioned(
          top: 113.h,
          right: 26.w,
          child: Opacity(
            opacity: 0.7,
            child: Image.asset(
              AppImages.onboardingDoodle2,
              width: 45.w,
              height: 45.h,
              fit: BoxFit.fill,
            ),
          ),
        ),

        Positioned(
          top: 116.h,
          left: 27.w,
          right: 245.07.w,
          bottom: bottomPosition,
          child: Opacity(
            opacity: 0.8,
            child: Transform.rotate(
              angle: -42.25 / 180,
              child: Image.asset(
                AppImages.onboardingDoodle3,
                width: 90.w,
                height: 54.h,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
      ],

      content: Column(
        children: [
          SizedBox(height: topSpacing),

          Text(
            "Let's Start Journey",
            textAlign: TextAlign.center,
            style: TextStyles.bold34,
          ),

          SizedBox(height: 75.h * heightFactor),

          Text(
            'Smart, Gorgeous & Fashionable\nCollection Explore Now',
            textAlign: TextAlign.center,
            style: TextStyles.regular16,
          ),

          SizedBox(height: 75.h * heightFactor),

          const OnboardingIndicator(currentIndex: 1),
        ],
      ),

      buttonText: 'Next',
      onPressed:
          onNext ??
          () {
            Navigator.pushReplacementNamed(context, Routes.onboardingThird);
          },
    );
  }
}
