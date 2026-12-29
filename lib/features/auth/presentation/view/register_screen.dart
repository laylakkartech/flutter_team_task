import 'package:byte_boutique/core/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';

import 'package:byte_boutique/core/widgets/app_button.dart';
import 'package:byte_boutique/core/widgets/app_icon_container.dart';
import 'package:byte_boutique/core/widgets/app_text_form_field.dart';

import 'package:byte_boutique/features/auth/presentation/widgets/auth_footer.dart';
import '../widgets/auth_header.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSize.paddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 66),

            Align(
              alignment: Alignment.centerLeft,
              child: AppIconContainer(
                icon: SvgPicture.asset(AppImages.arrowBackIosIcon),
                backgroundColor: AppColors.lightBackground,
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ),

            SizedBox(height: 11),

            const AuthHeader(
              title: 'Register Account',
              subtitle: 'Fill Your Details Or Continue With\nSocial Media',
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 30),

                      AppTextFormField(
                        label: 'Your Name',
                        hintText: 'xxxxxxxx',
                        hintStyle: TextStyles.medium14Grey.copyWith(
                          color: AppColors.blueGrey.withValues(alpha: 0.6),
                          height: 16 / 14,
                        ),
                        controller: _nameController,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your name';
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 12),

                      AppTextFormField(
                        label: 'Email Address',
                        hintText: 'xyz@gmail.com',

                        hintStyle: TextStyles.medium14Grey.copyWith(
                          color: AppColors.blueGrey.withValues(alpha: 0.6),
                          height: 16 / 14,
                        ),
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email';
                          }
                          final emailRegex = RegExp(
                            r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                          );

                          if (!emailRegex.hasMatch(value.trim())) {
                            return 'Please enter a valid email';
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 30),

                      AppTextFormField(
                        label: 'Password',
                        hintText: '••••••••',
                        hintStyle: TextStyles.medium14Grey.copyWith(
                          color: AppColors.blueGrey.withValues(alpha: 0.6),
                          height: 16 / 14,
                        ),
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          icon: _obscurePassword
                              ? SvgPicture.asset(
                                  AppImages.eyeOffIcon,
                                  width: 16.37,
                                  height: 13,
                                )
                              : Icon(
                                  Icons.visibility,

                                  color: AppColors.blueGrey,
                                ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }

                          if (value.length < 8) {
                            return 'Password must be at least 8 characters';
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 40),

                      AppButton(
                        text: 'Sign Up',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            // Register logic
                          }
                        },
                        backgroundColor: AppColors.primary,
                        textStyle: TextStyles.semiBold14.copyWith(
                          color: AppColors.white,
                          height: 22 / 14,
                        ),
                      ),

                      const SizedBox(height: 24),

                      AppButton(
                        text: 'Sign Up With Google',
                        onPressed: () {},
                        backgroundColor: AppColors.lightBackground,
                        textStyle: TextStyles.semiBold14.copyWith(
                          height: 22 / 14,
                        ),
                        icon: SvgPicture.asset(AppImages.googleIcon),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            AuthFooter(
              question: 'Already Have Account? ',
              buttonText: 'Log In',
              onPressed: () {
                Navigator.pop(context);
              },
            ),

            SizedBox(height: 47),
          ],
        ),
      ),
    );
  }
}
