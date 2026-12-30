import 'package:byte_boutique/core/utils/app_images.dart';
import 'package:byte_boutique/features/products/data/models/product_model.dart';
import 'package:byte_boutique/features/products/data/models/rating_model.dart';

const _description =
    'Programming And Software Engineering Are Your Passion? Then This Is Made '
    'For You As A Developer. Perfect Surprise For Any Programmer, Software '
    'Engineer, Developer, Coder, Computer Nerd Out There .....';

const _keyboard = '${AppImages.root}tshirt_keyboard.png';
const _programmer = '${AppImages.root}programmer_image.png';
const _definition = '${AppImages.root}tshirt_definition.png';
const _coding = '${AppImages.root}coding_tshirt.png';

const galleryImages = [
  _programmer,
  _keyboard,
  _definition,
  _coding,
  _programmer,
];

const designMainImage = '${AppImages.root}comment_tshirt.png';

List<ProductModel> dummyProducts = [
  ProductModel(
    id: 1,
    title: 'programmer T-shirt',
    description: _description,
    category: 'man',
    image: _keyboard,
    price: 150,
    rating: const RatingModel(rate: 4.5, count: 120),  ),
  ProductModel(
    id: 2,
    title: 'programmer T-shirt',
    description: _description,
    category: 'man',
    image: _programmer,
    price: 752,
    rating: const RatingModel(rate: 4.5, count: 120),  ),
];
