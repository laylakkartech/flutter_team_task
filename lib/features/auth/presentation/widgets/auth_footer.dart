import 'package:flutter/material.dart';

import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({
    super.key,
    required this.question,
    required this.buttonText,
    required this.onPressed,
  });

  final String question;
  final String buttonText;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          question,
          style: TextStyles.medium16.copyWith(
            color: AppColors.blueGrey,
            height: 1,
          ),
        ),

        TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            buttonText,
            style: TextStyles.medium16.copyWith(height: 1),
          ),
        ),
      ],
    );
  }
}
