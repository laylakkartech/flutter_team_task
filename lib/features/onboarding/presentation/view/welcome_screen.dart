import 'package:byte_boutique/core/layout/responsive_utils.dart';
import 'package:byte_boutique/core/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';

import '../widgets/onboarding_indicator.dart';
import '../widgets/onboarding_page.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, this.onGetStarted});

  final VoidCallback? onGetStarted;

  @override
  Widget build(BuildContext context) {
    final screenHeight = ResponsiveUtils.screenHeight(context);
    final heightFactor = (screenHeight / 812).clamp(0.0, 1.0);

    return OnboardingPage(
      decorations: [
        Positioned(
          top: 106.h,
          left: 59.w,
          child: Image.asset(
            AppImages.onboardingDoodle4,
            width: 27.w,
            height: 30.h,
            fit: BoxFit.fill,
          ),
        ),

        Positioned(
          top: 165.h,
          left: 259.w,
          child: Image.asset(
            AppImages.onboardingDoodle2,
            width: 45.w,
            height: 45.h,
            fit: BoxFit.fill,
          ),
        ),

        Positioned(
          top: 546.h,
          left: 242.w,
          right: 30.07.w,
          bottom: 165.51.h,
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

        Positioned(
          top: 613.h,
          left: 29.w,
          right: 263.31.w,
          bottom: 95.62.h,
          child: Transform.rotate(
            angle: 68.98,
            child: Image.asset(
              AppImages.onboardingDoodle1,
              width: 90.w,
              height: 54.h,
              fit: BoxFit.fill,
            ),
          ),
        ),
      ],

      content: Column(
        children: [
          SizedBox(height: 340.h * heightFactor),

          Text(
            'WELLCOME TO\nBYTE BOUTIQUE',
            textAlign: TextAlign.center,
            style: TextStyles.black30.copyWith(height: 1),
          ),

          SizedBox(height: 19.h * heightFactor),

          Image.asset(
            AppImages.onboardingDoodle5,
            width: 134.w,
            height: 18.h,
            fit: BoxFit.fill,
          ),

          SizedBox(height: 134.h * heightFactor),

          const OnboardingIndicator(currentIndex: 0),
        ],
      ),

      buttonText: 'Get Started',
      onPressed:
          onGetStarted ??
          () {
            debugPrint("gettttttttttttt");
            Navigator.pushReplacementNamed(context, Routes.onboardingSecond);
          },
    );
  }
}
