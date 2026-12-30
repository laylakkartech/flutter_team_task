import 'package:flutter/material.dart';

import 'package:byte_boutique/core/utils/text_styles.dart';

class RecoveryPasswordButton extends StatelessWidget {
  const RecoveryPasswordButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          'Recovery Password',
          style: TextStyles.regular12.copyWith(height: 16 / 12),
          textAlign: TextAlign.right,
        ),
      ),
    );
  }
}
