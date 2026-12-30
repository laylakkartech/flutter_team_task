import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextFormField extends StatelessWidget {
  const AppTextFormField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
    this.labelStyle,
    this.hintStyle,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon, // أيقونة اختيارية قبل النص (مثل أيقونة البحث في SearchView)
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.textInputAction,
    this.onTap,
    this.focusNode,
  });

  final String label;
  final String hintText;

  final TextEditingController? controller;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;

  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;

  final VoidCallback? onTap;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: labelStyle ?? TextStyles.medium16.copyWith(height: 1.25),
        ),
        SizedBox(height: 12.h),
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: keyboardType,
          obscureText: obscureText,
          validator: validator,
          onChanged: onChanged,
          onTap: onTap,
          textInputAction: textInputAction,
          style: TextStyles.medium14Grey.copyWith(color: AppColors.darkGrey),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle:
                hintStyle ?? TextStyles.medium14Grey.copyWith(height: 16 / 14),
            filled: true,
            fillColor: AppColors.lightBackground,
            isDense: true,
            constraints: BoxConstraints(minHeight: 48.h),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 12.h,
            ),
            prefixIcon: prefixIcon, // تمرير الأيقونة لـ InputDecoration
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.primary, width: 1),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }
}