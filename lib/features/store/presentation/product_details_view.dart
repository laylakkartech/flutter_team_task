import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:byte_boutique/features/store/data/dummy_products.dart';
import 'package:byte_boutique/features/store/data/product_model.dart';
import 'package:flutter/material.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  int? _selected;
  bool _expanded = false;
  bool _isFavorite = false;

  ProductModel get _product =>
      ModalRoute.of(context)!.settings.arguments as ProductModel;

  void _select(int index) {
    setState(() => _selected = index % galleryImages.length);
  }

  @override
  Widget build(BuildContext context) {
    final product = _product;
    return Scaffold(
      body: SafeArea(
        child: PageWidth(
          maxWidth: 600,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(AppSize.paddingHorizontal),
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 24),
                    Text(
                      product.title,
                      style: TextStyles.bold32.copyWith(fontSize: 26),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Men's T-shirt",
                      style: TextStyles.semiBold16,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '\$${product.price.toStringAsFixed(2)}',
                      style: TextStyles.semiBold24,
                    ),
                    _buildMainImage(),
                    const SizedBox(height: 24),
                    _buildThumbnails(),
                    const SizedBox(height: 32),
                    _buildDescription(),
                  ],
                ),
              ),
              _buildActions(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleButton(
          icon: Icons.chevron_left,
          onTap: () => Navigator.maybePop(context),
        ),
        const Text(
          'T-shirt Shop',
          style: TextStyles.medium16,
        ),
        CircleButton(
          icon: Icons.shopping_bag_outlined,
          showDot: true,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildMainImage() {
    return AspectRatio(
      aspectRatio: 335 / 250,
      child: Stack(
        children: [
          const Positioned.fill(child: CustomPaint(painter: _CurvePainter())),
          Positioned.fill(
            bottom: 28,
            child: AppImage(
              _selected == null ? designMainImage : galleryImages[_selected!],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Center(child: _buildArrows()),
          ),
        ],
      ),
    );
  }

  Widget _buildArrows() {
    Widget arrow(IconData icon, int step) {
      return InkWell(
        onTap: () => _select((_selected ?? 0) + step),
        child: Icon(icon, size: 18, color: AppColors.white),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: AppColors.blueGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [arrow(Icons.chevron_left, -1), arrow(Icons.chevron_right, 1)],
      ),
    );
  }

  Widget _buildThumbnails() {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: galleryImages.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSize.gap),
        itemBuilder: (_, index) => GestureDetector(
          onTap: () => _select(index),
          child: Container(
            width: 56,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppSize.radius),
            ),
            child: AppImage(galleryImages[index]),
          ),
        ),
      ),
    );
  }

  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          _product.description,
          maxLines: _expanded ? null : 4,
          overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: TextStyles.regular12
              .copyWith(fontSize: 14, height: 1.7),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Text(
              _expanded ? 'Read Less' : 'Read More',
              style: TextStyles.regular14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActions() {
    return Padding(
      padding: const EdgeInsets.all(AppSize.paddingHorizontal),
      child: Row(
        children: [
          CircleButton(
            icon: _isFavorite ? Icons.favorite : Icons.favorite_border,
            iconColor: _isFavorite ? AppColors.red : AppColors.darkGrey,
            onTap: () => setState(() => _isFavorite = !_isFavorite),
          ),
          const SizedBox(width: 40),
          Expanded(
            child: FilledButton.icon(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.shopping_bag_outlined, size: 20),
              label: const Text('Add To Cart', style: TextStyles.medium14),
            ),
          ),
        ],
      ),
    );
  }
}

class _CurvePainter extends CustomPainter {
  const _CurvePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path()
      ..moveTo(0, size.height - 40)
      ..quadraticBezierTo(
        size.width / 2,
        size.height + 20,
        size.width,
        size.height - 40,
      );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
