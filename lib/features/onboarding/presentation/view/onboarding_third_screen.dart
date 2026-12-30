import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:byte_boutique/core/layout/responsive_utils.dart';
import 'package:byte_boutique/core/routes/routes.dart';
import 'package:byte_boutique/core/services/shared_preferences_service.dart';
import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/app_snack_bar.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';

import '../widgets/onboarding_indicator.dart';
import '../widgets/onboarding_page.dart';

class OnboardingThirdScreen extends StatelessWidget {
  const OnboardingThirdScreen({
    super.key,
    required this.preferencesService,
    this.onNext,
  });

  final SharedPreferencesService preferencesService;
  final VoidCallback? onNext;

  Future<void> _completeOnboarding(BuildContext context) async {
    try {
      final isSaved = await preferencesService.setHasSeenOnboarding(true);

      if (!context.mounted) return;

      if (!isSaved) { // عرض الخطأ فقط إذا فشل حفظ حالة الـ onboarding
        AppSnackBar.showError(
          context: context,
          message: 'Could not save your progress. Please try again.',
        );
        return; // إيقاف الانتقال لأن الحفظ لم ينجح
      }

      if (onNext != null) {
        onNext!();
        return;
      }

      Navigator.pushReplacementNamed(context, Routes.signIn);
    } catch (_) {
      if (!context.mounted) return;

      AppSnackBar.showError(
        context: context,
        message: 'Something went wrong. Please try again.',
      );
    }
  }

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
      onPressed: () => _completeOnboarding(context),
    );
  }
}
