import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/features/favourite/presentation/widgets/favourite_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  List<Map<String, dynamic>> favouriteProducts = [
    {
      'title': 'Nike Jordan',
      'price': '\$58.7',
      'imageUrl': 'https://pngimg.com',
      'colors': [const Color(0xFFFF4C4C), const Color(0xFF007AFF)],
    },
    {
      'title': 'Nike Air Max',
      'price': '\$37.8',
      'imageUrl': 'https://pngimg.com',
      'colors': [const Color(0xFF5A6570), const Color(0xFFFF4C4C)],
    },
    {
      'title': 'Nike Club Max',
      'price': '\$47.7',
      'imageUrl': 'https://pngimg.com',
      'colors': [const Color(0xFF2B6CB0), const Color(0xFFF6AD55)],
    },
    {
      'title': 'Nike Air Max',
      'price': '\$57.6',
      'imageUrl': 'https://pngimg.com',
      'colors': [const Color(0xFF38A169), const Color(0xFF805AD5)],
    },
  ];

  void _removeProduct(int index) {
    setState(() {
      favouriteProducts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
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
          'Favourite',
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
              child: Icon(
                Icons.favorite_border,
                size: 20.sp,
                color: AppColors.darkGrey,
              ),
            ),
          ),
        ],
      ),
      body: favouriteProducts.isEmpty
          ? Center(
              child: Text(
                'No Favourite Items Yet',
                style: TextStyles.medium16.copyWith(
                  color: AppColors.blueGrey,
                  fontSize: 16.sp,
                ),
              ),
            )
          : Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSize.paddingHorizontal.w,
                vertical: 16.h,
              ),
              child: GridView.builder(
                itemCount: favouriteProducts.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14.w,
                  mainAxisSpacing: 14.h,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  final product = favouriteProducts[index];
                  return FavouriteItem(
                    title: product['title'],
                    price: product['price'],
                    imageUrl: product['imageUrl'],
                    colors: List<Color>.from(product['colors']),
                    onRemoveFavourite: () => _removeProduct(index),
                  );
                },
              ),
            ),
    );
  }
}