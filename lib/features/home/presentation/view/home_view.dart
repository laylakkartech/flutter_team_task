import 'package:byte_boutique/core/routes/routes.dart';
import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_empty_state.dart';
import 'package:byte_boutique/core/widgets/app_loading.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:byte_boutique/features/home/presentation/widgets/product_card.dart';
import 'package:byte_boutique/features/home/presentation/widgets/summer_banner.dart';
import 'package:byte_boutique/features/products/data/models/product_model.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:byte_boutique/core/utils/app_images.dart';



class HomeView extends StatefulWidget {
  final ProductsRepo productsRepo; 
  final VoidCallback? onMenuTap; 

  const HomeView({
    super.key,
    required this.productsRepo,
    this.onMenuTap,
  });

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  static const _categories = {
    'man': "men's clothing",
    'woman': "women's clothing",
    'child': 'kids',
  };
  String? _category;
  final Set<int> _favorites = {};
  late Future<List<ProductModel>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = widget.productsRepo.getProducts();
  }

  void _retry() {
    setState(() {
      _productsFuture = widget.productsRepo.getProducts();
    });
  }

  void _openDetails(ProductModel product) {
    Navigator.pushNamed(context, Routes.productDetails, arguments: product);
  }

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: AppSize.gap.h);

    return ListView(
      padding: EdgeInsets.all(AppSize.paddingHorizontal.w),
      children: [
        _buildHeader(),
        SizedBox(height: 20.h),
        _buildSearch(),
        SizedBox(height: 20.h),
        Text('Select Category', style: TextStyles.medium16),
        gap,
        _buildCategories(),
        gap,
        _buildSectionHeader('Popular T-shirt'),
        gap,
        _buildProducts(),
        gap,
        _buildSectionHeader('New Arrivals'),
        gap,
        const SummerBanner(),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
        IconButton(
          icon: const AppIcon(AppImages.menuIcon),
          onPressed: widget.onMenuTap,
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Text('Explore', style: TextStyles.bold32),
            Positioned(
              top: 0,
              left: -14.w,
              child: const AppIcon(AppImages.exploreLines, size: 18),
            ),
          ],
        ),
        CircleButton(icon: AppImages.bagIcon, showDot: true, onTap: () {}),
      ],
    );
  }

  Widget _buildSearch() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 52.h,
            child: TextField(
              style: TextStyles.regular12,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(vertical: 16.h),
                hintText: 'Looking for ......',
                hintStyle: TextStyles.regular12,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(14.r),
                  child: const AppIcon(AppImages.searchIcon, size: 20),
                ),                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 14.w),
        CircleButton(
          icon: AppImages.filterIcon,         
          size: 52,
          color: AppColors.primary,
          iconColor: AppColors.white,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildCategories() {
    final names = _categories.keys.toList();

    return SizedBox(
      height: 40.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: names.length,
        separatorBuilder: (_, __) => SizedBox(width: AppSize.gap.w),
        itemBuilder: (_, index) {
          final name = names[index];
          final selected = name == _category;
          return GestureDetector(
            onTap: () => setState(() => _category = selected ? null : name),
            child: Container(
              width: 108.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(8.r),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.categoryShadow,
                    offset: Offset(0, 2),
                    blurRadius: 48,
                  ),
                ],
              ),
              child: Text(
                name,
                style: TextStyles.medium12.copyWith(
                  color: selected ? AppColors.white : AppColors.charcoal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyles.medium16),
        GestureDetector(
          onTap: () {},
          child: Text('See all', style: TextStyles.medium12Primary),
        ),
      ],
    );
  }

  Widget _buildProducts() {
    return FutureBuilder<List<ProductModel>>(
      future: _productsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return SizedBox(height: AppSize.cardHeight.h, child: const AppLoading());
        }
        if (snapshot.hasError) {
          return AppEmptyState(
            message: snapshot.error.toString(),
            onRetry: _retry,
          );
        }
        final products = snapshot.data!
            .where((p) =>
                _category == null || p.category == _categories[_category])
            .take(2)
            .toList();
        if (products.isEmpty) {
          return const AppEmptyState(message: 'No products found');
        }
        return _buildGrid(products);
      },
    );
  }

  Widget _buildGrid(List<ProductModel> products) {
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: AppSize.cardHeight.h,
        crossAxisSpacing: AppSize.cardGap.w,
        mainAxisSpacing: AppSize.gap.h,
      ),
      itemBuilder: (_, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          isFavorite: _favorites.contains(product.id),
          onTap: () => _openDetails(product),
          onFavorite: () => setState(() {
            if (!_favorites.remove(product.id)) _favorites.add(product.id);
          }),
          onAdd: () {},
        );
      },
    );
  }
}
