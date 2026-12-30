import 'package:byte_boutique/core/routes/routes.dart';
import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/features/side_menu/presentation/widgets/avatar.dart';
import 'package:byte_boutique/features/side_menu/presentation/widgets/drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SideMenuView extends StatelessWidget {
  const SideMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.paddingHorizontal.w,
            vertical: 24.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: 28.h),
              _buildMenuList(context),
              const Spacer(),
              const Divider(color: AppColors.charcoal, thickness: 1),
              SizedBox(height: 8.h),
              _buildSignOut(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const MenuAvatar(imagePath: AppImages.Profile), // مسار الصورة الموحد بعد تصحيح app_images.dart
        SizedBox(height: 14.h),
        Text(
          'Programmer X',
          style: TextStyles.semiBold18.copyWith(color: AppColors.white),
        ),
      ],
    );
  }

  Widget _buildMenuList(BuildContext context) {
    return Column(
      children: [
        MenuTile(
          icon: Icons.person_outline,
          title: 'Profile',
          onTap: () => _navigateTo(context, Routes.profile),
        ),
        MenuTile(
          icon: Icons.shopping_bag_outlined,
          title: 'My Cart',
          onTap: () => _navigateTo(context, Routes.cart),
        ),
        MenuTile(
          icon: Icons.favorite_border,
          title: 'Favorite',
          onTap: () => _navigateTo(context, Routes.favourite),
        ),
        MenuTile(
          icon: Icons.receipt_long_outlined,
          title: 'Orders',
          onTap: () {},
        ),
        MenuTile(
          icon: Icons.notifications_none,
          title: 'Notifications',
          onTap: () => _navigateTo(context, Routes.notifications),
        ),
        MenuTile(
          icon: Icons.settings_outlined,
          title: 'Settings',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildSignOut(BuildContext context) {
    return SizedBox(
      height: 44.h,
      child: MenuTile(
        icon: Icons.logout,
        title: 'Sign Out',
        showArrow: false,
        onTap: () => _signOut(context),
      ),
    );
  }

  void _navigateTo(BuildContext context, String route) {
    Navigator.pop(context); // يغلق القائمة الجانبية قبل الانتقال
    Navigator.pushNamed(context, route);
  }

  void _signOut(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, Routes.signIn, (route) => false);
  }
}