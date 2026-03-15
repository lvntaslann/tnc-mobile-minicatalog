
import '../models/product_model.dart';
import '../services/product_services.dart';
import '../want_api_config.dart';
import 'product_data.dart';

class ProductsRepository {
  final ProductsApiService _apiService;

  ProductsRepository({ProductsApiService? apiService}) : _apiService = apiService ?? ProductsApiService();

  Future<List<Product>> loadProducts() async {
    if (!WantApiConfig.isConfigured) {
      return ProductsData.loadProductsFromJson();
    }

    try {
      final remoteProducts = await _apiService.fetchProducts();
      if (remoteProducts.isNotEmpty) {
        return remoteProducts;
      }
    } catch (_) {
    }

    return ProductsData.loadProductsFromJson();
  }
}