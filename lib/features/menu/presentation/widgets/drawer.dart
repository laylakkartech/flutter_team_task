import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MenuTile extends StatelessWidget{
  const MenuTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.showArrow=true,

  });
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool showArrow;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        child: Row(
          children: [
            Icon(icon,size: 22.r,color: AppColors.white,),
            SizedBox(width: 24.w,),
            Expanded(
              child: Text(title,
              style: TextStyles.medium16.copyWith(
                color:AppColors.white),
              ) ,
              ), 
              if (showArrow)
              Icon(
                Icons.chevron_right,
                size: 20.r,
                color: AppColors.blueGrey,
              ),
             
          ],
        ),
        ),
    );
  }
}