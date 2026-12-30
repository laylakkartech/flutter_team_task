import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouriteItem extends StatelessWidget {
  final String title;
  final String price;
  final String imageUrl;
  final List<Color> colors;
  final VoidCallback onRemoveFavourite;

  const FavouriteItem({
    super.key,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.colors,
    required this.onRemoveFavourite,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          GestureDetector(
            onTap: onRemoveFavourite,
            child: Container(
              width: 28.w,
              height: 28.w,
              decoration: const BoxDecoration(
                color: AppColors.lightBackground,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite,
                color: const Color(0xFFFF4C4C),
                size: 16.sp,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Image.network(
                imageUrl,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.checkroom,
                  size: 60.sp,
                  color: AppColors.darkGrey,
                ),
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'BEST SELLER',
            style: TextStyles.medium12Primary.copyWith(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyles.semiBold16.copyWith(
              color: AppColors.darkGrey,
              fontSize: 15.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: TextStyles.medium14.copyWith(
                  color: AppColors.darkGrey,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: colors
                    .map(
                      (color) => Container(
                        margin: EdgeInsets.only(left: 5.w),
                        width: 14.w,
                        height: 14.w,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.lightGrey,
                            width: 1,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}