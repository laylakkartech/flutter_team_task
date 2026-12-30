import 'package:byte_boutique/core/errors/app_exception.dart';
import 'package:byte_boutique/core/services/api_service.dart';
import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_empty_state.dart';
import 'package:byte_boutique/features/favourite/presentation/widgets/favourite_item.dart';
import 'package:byte_boutique/features/products/data/models/product_model.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  late final ProductsRepo _productsRepo;
  List<ProductModel> favouriteProducts = [];
  bool _isLoading = true;
  String? _errorMessage;

  final List<List<Color>> _defaultColors = const [
    [Color(0xFFFF4C4C), Color(0xFF007AFF)],
    [Color(0xFF5A6570), Color(0xFFFF4C4C)],
    [Color(0xFF2B6CB0), Color(0xFFF6AD55)],
    [Color(0xFF38A169), Color(0xFF805AD5)],
  ];

  @override
  void initState() {
    super.initState();
    _productsRepo = ProductsRepoImpl(apiService: ApiService());
    _fetchFavourites();
  }

  Future<void> _fetchFavourites() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final products = await _productsRepo.getProducts();
      if (!mounted) return;
      setState(() {
        favouriteProducts = products.take(6).toList();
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
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ): _errorMessage != null
              ? AppEmptyState(
                  message: _errorMessage!,
                  icon: Icons.error_outline,
                  onRetry: _fetchFavourites,
                )
              : favouriteProducts.isEmpty
                  ? const AppEmptyState(
                      message: 'No Favourite Items Yet',
                      icon: Icons.favorite_border,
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
                            title: product.title,
                            price: '\$${product.price.toStringAsFixed(2)}',
                            imageUrl: product.image,
                            colors: _defaultColors[index % _defaultColors.length],
                            onRemoveFavourite: () => _removeProduct(index),
                          );
                        },
                      ),
                    ),
    );
  }
}