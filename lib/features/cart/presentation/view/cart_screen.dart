import 'package:byte_boutique/core/errors/app_exception.dart';
import 'package:byte_boutique/core/services/api_service.dart';
import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_button.dart';
import 'package:byte_boutique/core/widgets/app_empty_state.dart';
import 'package:byte_boutique/features/cart/presentation/widgets/cart_item.dart';
import 'package:byte_boutique/features/products/data/models/product_model.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late final ProductsRepo _productsRepo;
  List<ProductModel> _products = [];
  List<int> _quantities = [];
  bool _isLoading = true;
  String? _errorMessage;

  final double deliveryFee = 60.20;

  @override
  void initState() {
    super.initState();
    _productsRepo = ProductsRepoImpl(apiService: ApiService());
    _fetchCartItems();
  }

  Future<void> _fetchCartItems() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final items = await _productsRepo.getProducts();
      if (!mounted) return;
      final selected = items.take(3).toList();
      setState(() {
        _products = selected;
        _quantities = List<int>.filled(selected.length, 1, growable: true);
        _isLoading = false;
      });
    } on AppException catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.message;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Something went wrong. Please try again.';
        _isLoading = false;
      });
    }
  }

  double get subtotal {
    double total = 0;
    for (int i = 0; i < _products.length; i++) {
      total += _products[i].price * _quantities[i];
    }
    return total;
  }

  void _incrementQuantity(int index) {
    setState(() {
      _quantities[index]++;
    });
  }

  void _decrementQuantity(int index) {
    setState(() {
      if (_quantities[index] > 1) {
        _quantities[index]--;
      }
    });
  }

  void _deleteItem(int index) {
    setState(() {
      _products.removeAt(index);
      _quantities.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final double totalCost = _products.isEmpty ? 0 : subtotal + deliveryFee;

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
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.primary),
            )
          : _errorMessage != null
              ? AppEmptyState(
                  message: _errorMessage!,
                  icon: Icons.error_outline,
                  onRetry: _fetchCartItems,
                )
              : Column(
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
                              '${_products.length} Item',
                              style: TextStyles.medium16.copyWith(
                                color: AppColors.darkGrey,
                                fontSize: 16.sp,
                              ),
                            ),
                            SizedBox(height: 14.h),
                            Expanded(
                              child: _products.isEmpty
                                  ? const AppEmptyState(
                                      message: 'Your Cart Is Empty',
                                      icon: Icons.shopping_bag_outlined,
                                    )
                                  : ListView.builder(
                                      itemCount: _products.length,
                                      itemBuilder: (context, index) {
                                        final product = _products[index];
                                        return CartItem(
                                          title: product.title,
                                          price:
                                              '\$${product.price.toStringAsFixed(2)}',
                                          imageUrl: product.image,
                                          quantity: _quantities[index],
                                          onIncrement: () =>
                                              _incrementQuantity(index),
                                          onDecrement: () =>
                                              _decrementQuantity(index),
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
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24.r),
                        ),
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
                                style: TextStyles.medium16.copyWith(color: AppColors.navy,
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
                                '\$${(_products.isEmpty ? 0.0 : deliveryFee).toStringAsFixed(2)}',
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