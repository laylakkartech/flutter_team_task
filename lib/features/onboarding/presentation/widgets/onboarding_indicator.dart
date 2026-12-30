import 'package:flutter/material.dart';

import 'package:byte_boutique/core/utils/app_colors.dart';

class OnboardingIndicator extends StatelessWidget {
  const OnboardingIndicator({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final isActive = index == currentIndex;

        return Padding(
          padding: EdgeInsets.only(right: index == 2 ? 0 : 10),
          child: Container(
            width: (index == 0 ? 42 : 28),
            height: 5,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(3),
              color: isActive ? AppColors.white : AppColors.primary,
            ),
          ),
        );
      }),
    );
  }
}
