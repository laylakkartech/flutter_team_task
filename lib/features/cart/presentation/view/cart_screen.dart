import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_button.dart';
import 'package:byte_boutique/features/cart/presentation/widgets/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Map<String, dynamic>> cartItems = [
    {
      'title': 'Nike Club Max',
      'price': 584.95,
      'quantity': 1,
      'imageUrl': 'https://pngimg.com',
    },
    {
      'title': 'Nike Air Max 200',
      'price': 94.05,
      'quantity': 1,
      'imageUrl': 'https://pngimg.com',
    },
    {
      'title': 'Nike Air Max 270 Essential',
      'price': 74.95,
      'quantity': 1,
      'imageUrl': 'https://pngimg.com',
    },
  ];

  final double deliveryFee = 60.20;

  double get subtotal {
    double total = 0;
    for (var item in cartItems) {
      total += (item['price'] as double) * (item['quantity'] as int);
    }
    return total;
  }

  void _incrementQuantity(int index) {
    setState(() {
      cartItems[index]['quantity']++;
    });
  }

  void _decrementQuantity(int index) {
    setState(() {
      if (cartItems[index]['quantity'] > 1) {
        cartItems[index]['quantity']--;
      }
    });
  }

  void _deleteItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final double totalCost = cartItems.isEmpty ? 0 : subtotal + deliveryFee;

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
          'My Cart',
          style: TextStyles.semiBold16.copyWith(
            color: AppColors.darkGrey,
            fontSize: 16.sp,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSize.paddingHorizontal.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),
                  Text(
                    '${cartItems.length} Item',
                    style: TextStyles.medium16.copyWith(
                      color: AppColors.darkGrey,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Expanded(
                    child: cartItems.isEmpty
                        ? Center(
                            child: Text(
                              'Your Cart Is Empty',
                              style: TextStyles.medium16.copyWith(
                                color: AppColors.blueGrey,
                                fontSize: 16.sp,
                              ),
                            ),)
                        : ListView.builder(
                            itemCount: cartItems.length,
                            itemBuilder: (context, index) {
                              final item = cartItems[index];
                              return CartItem(
                                title: item['title'],
                                price: '\$${(item['price'] as double).toStringAsFixed(2)}',
                                imageUrl: item['imageUrl'],
                                quantity: item['quantity'],
                                onIncrement: () => _incrementQuantity(index),
                                onDecrement: () => _decrementQuantity(index),
                                onDelete: () => _deleteItem(index),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Subtotal',
                      style: TextStyles.medium16.copyWith(
                        color: AppColors.blueGrey,
                        fontSize: 16.sp,
                      ),
                    ),
                    Text(
                      '\$${subtotal.toStringAsFixed(2)}',
                      style: TextStyles.medium16.copyWith(
                        color: AppColors.navy,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Delivery',
                      style: TextStyles.medium16.copyWith(
                        color: AppColors.blueGrey,
                        fontSize: 16.sp,
                      ),
                    ),
                    Text(
                      '\$${(cartItems.isEmpty ? 0.0 : deliveryFee).toStringAsFixed(2)}',
                      style: TextStyles.medium16.copyWith(
                        color: AppColors.navy,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  child: const Divider(color: AppColors.lightGrey),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Cost',
                      style: TextStyles.medium16.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: 16.sp,
                      ),
                    ),
                    Text(
                      '\$${totalCost.toStringAsFixed(2)}',
                      style: TextStyles.semiBold16.copyWith(
                        color: AppColors.primary,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                AppButton(
                  text: 'Checkout',
                  width: double.infinity,
                  height: 50,
                  borderRadius: 14.r,
                  backgroundColor: AppColors.primary,
                  textStyle: TextStyles.semiBold14.copyWith(
                    color: AppColors.white,
                    fontSize: 14.sp,
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}