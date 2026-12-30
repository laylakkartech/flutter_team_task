import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MenuAvatar extends StatelessWidget{
  const MenuAvatar({super.key, required this.imagePath});
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 96.w,
      height: 96.h,
      child: ClipOval(
        child: Container(
        color:AppColors.charcoal,
        child: AppImage("assets/images/menu_photo.png"),
      ),
      ),
    );
  }
}