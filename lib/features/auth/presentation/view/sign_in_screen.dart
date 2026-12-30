import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:byte_boutique/core/errors/app_exception.dart';
import 'package:byte_boutique/core/helper_function/validators.dart';
import 'package:byte_boutique/core/routes/routes.dart';
import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/app_snack_bar.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_button.dart';
import 'package:byte_boutique/core/widgets/app_icon_container.dart';
import 'package:byte_boutique/core/widgets/app_loading.dart';
import 'package:byte_boutique/core/widgets/app_text_form_field.dart';
import 'package:byte_boutique/core/widgets/recovery_password_button.dart';

import 'package:byte_boutique/features/auth/data/repo/auth_repo.dart';

import '../widgets/auth_footer.dart';
import '../widgets/auth_header.dart';

class SignInScreen extends StatefulWidget {
  final AuthRepo authRepo;

  const SignInScreen({super.key, required this.authRepo});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    if (_isLoading) return;

    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await widget.authRepo.login(
        username: _usernameController.text.trim(),
        password: _passwordController.text,
      );

      if (!mounted) return;
      AppSnackBar.showSuccess(context: context, message: 'Login successful!');

      Navigator.pushNamedAndRemoveUntil(context, Routes.home, (route) => false);
    } on AppException catch (error) {
      if (!mounted) return;

      AppSnackBar.showError(context: context, message: error.message);
    } catch (_) {
      if (!mounted) return;

      AppSnackBar.showError(
        context: context,
        message: 'Something went wrong. Please try again.',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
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
            const SizedBox(height: 66),

            Align(
              alignment: Alignment.centerLeft,
              child: AppIconContainer(
                icon: SvgPicture.asset(AppImages.arrowBackIosIcon),
                backgroundColor: AppColors.lightBackground,
                onTap: () {},
              ),
            ),

            const SizedBox(height: 11),

            const AuthHeader(
              title: 'Hello Again!',
              subtitle: 'Fill Your Details Or Continue With\nSocial Media',
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 30),

                      AppTextFormField(
                        label: 'Username',
                        hintText: 'Enter your username',
                        hintStyle: TextStyles.medium14Grey.copyWith(
                          color: AppColors.blueGrey.withValues(alpha: 0.6),
                          height: 16 / 14,
                        ),
                        controller: _usernameController,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        validator: Validators.validateUsername,
                      ),

                      const SizedBox(height: 30),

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
                        validator: Validators.validatePassword,
                      ),

                      const SizedBox(height: 12),

                      RecoveryPasswordButton(onPressed: () {}),

                      const SizedBox(height: 24),

                      AppButton(
                        text: 'Sign In',
                        onPressed: _isLoading ? () {} : _handleSignIn,
                        backgroundColor: AppColors.primary,
                        textStyle: TextStyles.semiBold14.copyWith(
                          color: AppColors.white,
                          height: 22 / 14,
                        ),
                        icon: _isLoading
                            ? const AppLoading(
                                size: 18,
                                strokeWidth: 2,
                                color: AppColors.white,
                              )
                            : null,
                      ),

                      const SizedBox(height: 24),

                      AppButton(
                        text: 'Sign In With Google',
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
              question: 'New User? ',
              buttonText: 'Create Account',
              onPressed: () {
                Navigator.pushNamed(context, Routes.register);
              },
            ),

            const SizedBox(height: 47),
          ],
        ),
      ),
    );
  }
}
