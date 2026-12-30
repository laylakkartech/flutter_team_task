import 'package:byte_boutique/core/services/api_service.dart';
import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_empty_state.dart';
import 'package:byte_boutique/features/notifications/presentation/widgets/notification_item.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final ProductsRepo _productsRepo;

  final List<Map<String, String>> recentNotifications = [
    {
      'title': 'Thanks you for purchasing',
      'subtitle': 'Your order will be shipped in 2-4 days',
      'timeAgo': '7 min ago',
      'image': 'https://fakestoreapi.com',
    },
    {
      'title': 'We Have New Products With Offers',
      'subtitle': '\$364.95  \$260.00',
      'timeAgo': '40 min ago',
      'image':
          'https://fakestoreapi.com',
    },
  ];

  final List<Map<String, String>> yesterdayNotifications = [
    {
      'title': 'We Have New Products With Offers',
      'subtitle': '\$364.95  \$260.00',
      'timeAgo': '40 min ago',
      'image': 'https://fakestoreapi.com',
    },
    {
      'title': 'We Have New Products With Offers',
      'subtitle': '\$364.95  \$260.00',
      'timeAgo': '40 min ago',
      'image': 'https://fakestoreapi.com',
    },
  ];

  @override
  void initState() {
    super.initState();
    _productsRepo = ProductsRepoImpl(apiService: ApiService());
    _loadProductImages();
  }

  Future<void> _loadProductImages() async {
    try {
      final products = await _productsRepo.getProducts();
      if (!mounted || products.length < 4) return;
      setState(() {
        recentNotifications[0]['image'] = products[0].image;
        recentNotifications[1]['image'] = products[1].image;
        yesterdayNotifications[0]['image'] = products[2].image;
        yesterdayNotifications[1]['image'] = products[3].image;
      });
    } catch (_) {
      // تبقى الروابط الاحتياطية في حال تعذر الاتصال
    }
  }

  void _clearAllNotifications() {
    setState(() {
      recentNotifications.clear();
      yesterdayNotifications.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isEmpty =
        recentNotifications.isEmpty && yesterdayNotifications.isEmpty;return Scaffold(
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
            padding: EdgeInsets.only(right: 16.w),child: CircleAvatar(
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
          ? const AppEmptyState(
              message: 'No Notifications Yet',
              icon: Icons.notifications_off_outlined,
            )
          : SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSize.paddingHorizontal.w,
                vertical: 16.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (recentNotifications.isNotEmpty) ...[
                    Text(
                      'Recent',
                      style: TextStyles.semiBold16.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    ...recentNotifications.map(
                      (item) => NotificationItem(
                        title: item['title']!,
                        subtitle: item['subtitle']!,
                        timeAgo: item['timeAgo']!,
                        imageUrl: item['image']!,
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],
                  if (yesterdayNotifications.isNotEmpty) ...[
                    Text(
                      'Yesterday',
                      style: TextStyles.semiBold16.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    ...yesterdayNotifications.map(
                      (item) => NotificationItem(
                        title: item['title']!,
                        subtitle: item['subtitle']!,
                        timeAgo: item['timeAgo']!,
                        imageUrl: item['image']!,
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}