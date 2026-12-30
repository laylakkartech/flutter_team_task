import 'package:byte_boutique/core/errors/app_exception.dart';
import 'package:byte_boutique/core/services/api_link.dart';
import 'package:byte_boutique/core/services/api_service.dart';

import '../models/product_model.dart';
import 'products_repo.dart';

class ProductsRepoImpl implements ProductsRepo {
  final ApiService _apiService;

  ProductsRepoImpl({required ApiService apiService}) : _apiService = apiService;

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await _apiService.get(
      baseUrl: ApiLink.fakeStoreBaseUrl,
      endpoint: ApiLink.products,
    );

    if (response is! List) {
      throw const ParsingException(message: 'Invalid products response.');
    }

    try {
      return response
          .map((item) {
            if (item is! Map<String, dynamic>) {
              throw const ParsingException(message: 'Invalid product data.');
            }

            return ProductModel.fromJson(item);
          })
          .toList(growable: false);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ParsingException(message: 'Failed to process products data.');
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    final response = await _apiService.get(
      baseUrl: ApiLink.fakeStoreBaseUrl,
      endpoint: '${ApiLink.products}/$id',
    );

    if (response is! Map<String, dynamic>) {
      throw const ParsingException(message: 'Invalid product response.');
    }

    try {
      return ProductModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ParsingException(message: 'Failed to process product data.');
    }
  }
}
