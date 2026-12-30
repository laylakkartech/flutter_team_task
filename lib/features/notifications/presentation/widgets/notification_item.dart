import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationItem extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? oldPrice;
  final String? newPrice;
  final String timeAgo;
  final String imageUrl;

  const NotificationItem({
    super.key,
    required this.title,
    this.subtitle,
    this.oldPrice,
    this.newPrice,
    required this.timeAgo,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 65.w,
            height: 65.w,
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: AppColors.lightBackground,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.checkroom,
                size: 35.sp,
                color: AppColors.darkGrey,
              ),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyles.medium14.copyWith(
                    color: AppColors.darkGrey,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 6.h),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: TextStyles.regular12.copyWith(
                      color: AppColors.blueGrey,
                      fontSize: 12.sp,
                    ),
                  ),
                if (oldPrice != null && newPrice != null)
                  Row(
                    children: [
                      Text(
                        oldPrice!,
                        style: TextStyles.medium13.copyWith(
                          color: AppColors.blueGrey,
                          decoration: TextDecoration.lineThrough,
                          fontSize: 13.sp,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        newPrice!,
                        style: TextStyles.medium13.copyWith(
                          color: AppColors.navy,
                          fontWeight: FontWeight.w600,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          Text(
            timeAgo,
            style: TextStyles.medium11.copyWith(
              color: AppColors.blueGrey,
              fontSize: 11.sp,
            ),
          ),
        ],
      ),
    );
  }
}