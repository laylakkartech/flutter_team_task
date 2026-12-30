import 'package:byte_boutique/core/utils/app_colors.dart';
import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/core/utils/app_size.dart';
import 'package:byte_boutique/core/utils/text_styles.dart';
import 'package:byte_boutique/core/widgets/app_button.dart';
import 'package:byte_boutique/core/widgets/common_widgets.dart';
import 'package:byte_boutique/features/products/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  static const _thumbnailCount = 5;
  bool _expanded = false;
  bool _isFavorite = false;

  ProductModel get _product =>
      ModalRoute.of(context)!.settings.arguments as ProductModel;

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
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.bold32.copyWith(fontSize: 26.sp),
                  ),
                  SizedBox(height: 8.h),
                  Text(product.category, style: TextStyles.semiBold16),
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
         icon: AppImages.arrowBackIosIcon,
          onTap: () => Navigator.maybePop(context),
        ),
        Text('T-shirt Shop', style: TextStyles.medium16),
        CircleButton(
        icon: AppImages.bagIcon,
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
          Positioned.fill(bottom: 28.h, child: AppImage(_product.image)),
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
    Widget arrow(IconData icon) {
      return InkWell(
        onTap: () {},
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
        children: [arrow(Icons.chevron_left), arrow(Icons.chevron_right)],
      ),
    );
  }

  Widget _buildThumbnails() {
    return SizedBox(
      height: 56.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _thumbnailCount,
        separatorBuilder: (__,_) => SizedBox(width: AppSize.gap.w),
        itemBuilder: (__, _) => Container(
          width: 56.w,
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSize.radius.r),
          ),
          child: AppImage(_product.image),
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
          style: TextStyles.regular12.copyWith(fontSize: 14.sp, height: 1.7),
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
               icon: _isFavorite
                ? AppImages.heartFilledIcon
                : AppImages.heartIcon,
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
             icon: const AppIcon(AppImages.bagIcon,
              size: 20, color: AppColors.white),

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