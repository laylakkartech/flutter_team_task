import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/features/notifications/presentation/widgets/notification_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  List<Map<String, String>> recentNotifications = [
    {
      'title': 'Thanks you for\npurchasing',
      'subtitle': 'Your order will be shipped\nin 2-4 days',
      'timeAgo': '7 min ago',
      'imageUrl': 'https://pngimg.com',
    },
    {
      'title': 'We Have New\nProducts With Offers',
      'oldPrice': '\$364.95',
      'newPrice': '\$260.00',
      'timeAgo': '40 min ago',
      'imageUrl': 'https://pngimg.com',
    },
  ];

  List<Map<String, String>> yesterdayNotifications = [
    {
      'title': 'We Have New\nProducts With Offers',
      'oldPrice': '\$364.95',
      'newPrice': '\$260.00',
      'timeAgo': '40 min ago',
      'imageUrl': 'https://pngimg.com',
    },
    {
      'title': 'We Have New\nProducts With Offers',
      'oldPrice': '\$364.95',
      'newPrice': '\$260.00',
      'timeAgo': '40 min ago',
      'imageUrl': 'https://pngimg.com',
    },
  ];

  void _clearAllNotifications() {
    setState(() {
      recentNotifications.clear();
      yesterdayNotifications.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isEmpty =
        recentNotifications.isEmpty && yesterdayNotifications.isEmpty;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: AppColors.lightBackground,
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: CircleAvatar(
            backgroundColor: AppColors.white,
            child: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new,
                size: 16.sp,
                color: AppColors.darkGrey,
              ),
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
            ),
          ),
        ),
        title: Text(
          'Notifications',
          style: TextStyles.semiBold16.copyWith(
            color: AppColors.darkGrey,
            fontSize: 16.sp,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: CircleAvatar(
              backgroundColor: AppColors.white,
              child: IconButton(
                icon: Icon(
                  Icons.delete_outline,
                  size: 20.sp,
                  color: AppColors.darkGrey,
                ),
                onPressed: _clearAllNotifications,
              ),
            ),
          ),
        ],
      ),
      body: isEmpty
          ? Center(
              child: Text(
                'No Notifications Yet',
                style: TextStyles.medium16.copyWith(
                  color: AppColors.blueGrey,
                  fontSize: 16.sp,
                ),
              ),
            )
          : SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSize.paddingHorizontal.w,
                vertical: 16.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [if (recentNotifications.isNotEmpty) ...[
                    Text(
                      'Recent',
                      style: TextStyles.semiBold18.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: 18.sp,
                      ),
                    ),
                    SizedBox(height: 14.h),
                    ...recentNotifications.map(
                      (item) => NotificationItem(
                        title: item['title']!,
                        subtitle: item['subtitle'],
                        oldPrice: item['oldPrice'],
                        newPrice: item['newPrice'],
                        timeAgo: item['timeAgo']!,
                        imageUrl: item['imageUrl']!,
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],
                  if (yesterdayNotifications.isNotEmpty) ...[
                    Text(
                      'Yesterday',
                      style: TextStyles.semiBold18.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: 18.sp,
                      ),
                    ),
                    SizedBox(height: 14.h),
                    ...yesterdayNotifications.map(
                      (item) => NotificationItem(
                        title: item['title']!,
                        subtitle: item['subtitle'],
                        oldPrice: item['oldPrice'],
                        newPrice: item['newPrice'],
                        timeAgo: item['timeAgo']!,
                        imageUrl: item['imageUrl']!,
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}