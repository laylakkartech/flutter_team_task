import 'package:byte_boutique/core/routes/routes.dart';
import 'package:byte_boutique/core/services/api_link.dart';
import 'package:byte_boutique/core/services/api_service.dart';
import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_button.dart';
import 'package:byte_boutique/core/widgets/app_text_form_field.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:byte_boutique/core/widgets/recovery_password_button.dart';
import 'package:byte_boutique/features/profile/data/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _nameController = TextEditingController(
    text: 'Programmer X',
  );
  final TextEditingController _emailController = TextEditingController(
    text: 'programmerx@gmail.com',
  );
  final TextEditingController _passwordController = TextEditingController(
    text: '12345678',
  );

  bool _obscurePassword = true;
  bool _isLoading = false;
  bool _isSaving = false;
  UserModel? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    setState(() => _isLoading = true);
    try {
      final response = await ApiService().get(
        baseUrl: ApiLink.fakeStoreBaseUrl,
        endpoint: '${ApiLink.users}/1',
      );

      final Map<String, dynamic> data = response is Map<String, dynamic>
          ? response
          : Map<String, dynamic>.from((response as dynamic).data as Map);

      final user = UserModel.fromJson(data);
      if (!mounted) return;

      setState(() {
        _currentUser = user;
        _nameController.text =
            '${user.name.firstName} ${user.name.lastName}'.trim();
        _emailController.text = user.email;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذر تحميل بيانات البروفايل')),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.paddingHorizontal.w,
            vertical: 16.h,
          ),
          child: Column(
            children: [
              _buildHeader(context),
              SizedBox(height: 24.h),
              _buildAvatar(),
              SizedBox(height: 28.h),
              if (_isLoading) ...[
                const LinearProgressIndicator(),
                SizedBox(height: 16.h),
              ],
              _buildForm(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 44.h,
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Center(
              child: Text('Profile', style: TextStyles.semiBold18),
            ),
          ),
          SizedBox(width: 44.w),
        ],
      ),
    );
  }Widget _buildAvatar() {
    return SizedBox(
      width: 96.w,
      height: 96.h,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipOval(
              child: Container(
                color: AppColors.lightGrey,
                child: const AppImage('${AppImages.root}profile.png'),
              ),
            ),
          ),
          Positioned(
            right: 2.w,
            bottom: 2.h,
            child: CircleAvatar(
              radius: 11.r,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.check, size: 13.r, color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return Column(
      children: [
        AppTextFormField(
          label: 'Your Name',
          hintText: 'Enter your name',
          controller: _nameController,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 16.h),
        AppTextFormField(
          label: 'Email Address',
          hintText: 'Enter your email',
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 16.h),
        AppTextFormField(
          label: 'Password',
          hintText: 'Enter your password',
          controller: _passwordController,
          obscureText: _obscurePassword,
          textInputAction: TextInputAction.done,
          suffixIcon: IconButton(
            onPressed: _togglePasswordVisibility,
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: AppColors.blueGrey,
              size: 20.r,
            ),
          ),
        ),
        SizedBox(height: 10.h),
        RecoveryPasswordButton(
          onPressed: () =>
              Navigator.pushNamed(context, Routes.recoveryPassword),
        ),
        SizedBox(height: 28.h),
        AppButton(
          text: 'Save Now',
          backgroundColor: AppColors.primary,
          textStyle: TextStyles.medium14.copyWith(color: AppColors.white),
          onPressed: () {
            if (!_isSaving) _onSave();
          },
        ),
      ],
    );
  }

  void _togglePasswordVisibility() {
    setState(() => _obscurePassword = !_obscurePassword);
  }

  Future<void> _onSave() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    try {
      final parts = _nameController.text.trim().split(RegExp(r'\s+'));
      final firstName = parts.isNotEmpty ? parts.first : '';
      final lastName = parts.length > 1 ? parts.sublist(1).join(' ') : '';

      final payload = <String, dynamic>{
        ...?_currentUser?.toJson(),
        'email': _emailController.text.trim(),
        'name': {
          'firstname': firstName,
          'lastname': lastName,
        },
      };

      await ApiService().put(
        baseUrl: ApiLink.fakeStoreBaseUrl,
        endpoint: '${ApiLink.users}/${_currentUser?.id ?? 1}',
        body: payload,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('فشل تحديث البروفايل')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }
}