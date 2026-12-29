import 'package:byte_boutique/core/routes/routes.dart';
import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:byte_boutique/features/store/data/dummy_products.dart';
import 'package:byte_boutique/features/store/data/product_model.dart';
import 'package:byte_boutique/features/store/presentation/widgets/product_card.dart';
import 'package:byte_boutique/features/store/presentation/widgets/summer_banner.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  static const _categories = ['man', 'woman', 'child'];
  String? _category;
  final Set<int> _favorites = {2};

  List<ProductModel> get _products => _category == null
      ? dummyProducts
      : dummyProducts.where((p) => p.category == _category).toList();

  void _openDetails(ProductModel product) {
    Navigator.pushNamed(
      context,
      Routes.productDetails,
      arguments: product,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidth(
          child: ListView(
            padding: const EdgeInsets.all(AppSize.paddingHorizontal),
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildSearch(),
              const SizedBox(height: 20),
              const Text(
                'Select Category',
                style: TextStyles.medium16,
              ),
              const SizedBox(height: AppSize.gap),
              _buildCategories(),
              const SizedBox(height: AppSize.gap),
              _buildSectionHeader('Popular T-shirt'),
              const SizedBox(height: AppSize.gap),
              _buildProducts(),
              const SizedBox(height: AppSize.gap),
              _buildSectionHeader('New Arrivals'),
              const SizedBox(height: AppSize.gap),
              const SummerBanner(),
            ],
          ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(icon: const Icon(Icons.sort), onPressed: () {}),
        const Text(
          'Explore',
          style: TextStyles.bold32,
        ),
        CircleButton(
          icon: Icons.shopping_bag_outlined,
          showDot: true,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildSearch() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 52,
            child: TextField(
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
              hintText: 'Looking for ......',
              hintStyle: TextStyles.regular12,
              prefixIcon: const Icon(Icons.search, size: 20),
              filled: true,
              fillColor: AppColors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          ),
        ),
        const SizedBox(width: 14),
        SizedBox.square(
          dimension: 52,
          child: FittedBox(
            child: CircleButton(
              icon: Icons.tune,
              color: AppColors.primary,
              iconColor: AppColors.white,
              onTap: () {},
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSize.gap),
        itemBuilder: (_, index) {
          final name = _categories[index];
          final selected = name == _category;
          return GestureDetector(
            onTap: () => setState(() => _category = selected ? null : name),
            child: Container(
              width: 108,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(8),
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
          child: const Text(
            'See all',
            style: TextStyles.medium12Primary,
          ),
        ),
      ],
    );
  }

  Widget _buildProducts() {
    final products = _products;
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: AppSize.cardMaxWidth,
        mainAxisExtent: AppSize.cardHeight,
        crossAxisSpacing: AppSize.cardGap,
        mainAxisSpacing: AppSize.gap,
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
