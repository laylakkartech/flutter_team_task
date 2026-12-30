import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_button.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:byte_boutique/features/store/data/dummy_products.dart';
import 'package:byte_boutique/features/store/data/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(AppSize.paddingHorizontal.w),
                children: [
                  _buildHeader(),
                  SizedBox(height: 24.h),
                  Text(
                    product.title,
                    style: TextStyles.bold32.copyWith(fontSize: 26.sp),
                  ),
                  SizedBox(height: 8.h),
                  Text("Men's T-shirt", style: TextStyles.semiBold16),
                  SizedBox(height: 8.h),
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: TextStyles.semiBold24,
                  ),
                  _buildMainImage(),
                  SizedBox(height: 24.h),
                  _buildThumbnails(),
                  SizedBox(height: 32.h),
                  _buildDescription(),
                ],
              ),
            ),
            _buildActions(),
          ],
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
        Text('T-shirt Shop', style: TextStyles.medium16),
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
            bottom: 28.h,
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
        child: Icon(icon, size: 18.r, color: AppColors.white),
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        color: AppColors.blueGrey,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [arrow(Icons.chevron_left, -1), arrow(Icons.chevron_right, 1)],
      ),
    );
  }

  Widget _buildThumbnails() {
    return SizedBox(
      height: 56.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: galleryImages.length,
        separatorBuilder: (__, _) => SizedBox(width: AppSize.gap.w),
        itemBuilder: (_, index) => GestureDetector(
          onTap: () => _select(index),
          child: Container(
            width: 56.w,
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppSize.radius.r),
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
              .copyWith(fontSize: 14.sp, height: 1.7),
        ),
        SizedBox(height: 8.h),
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
      padding: EdgeInsets.all(AppSize.paddingHorizontal.w),
      child: Row(
        children: [
          CircleButton(
            icon: _isFavorite ? Icons.favorite : Icons.favorite_border,
            iconColor: _isFavorite ? AppColors.red : AppColors.darkGrey,
            size: 52,
            onTap: () => setState(() => _isFavorite = !_isFavorite),
          ),
          SizedBox(width: 40.w),
          Expanded(
            child: AppButton(
              text: 'Add To Cart',
              onPressed: () {},
              backgroundColor: AppColors.primary,
              textStyle: TextStyles.medium14,
              borderRadius: 14.r,
              iconSpacing: 14.w,
              icon: Icon(
                Icons.shopping_bag_outlined,
                size: 20.r,
                color: AppColors.white,
              ),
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
