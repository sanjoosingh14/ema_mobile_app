import 'package:ema_mobile_app/data/datasources/local/hive_service.dart';
import 'package:ema_mobile_app/data/datasources/remote/api_client.dart';
import 'package:ema_mobile_app/data/models/product_model.dart';
import 'package:ema_mobile_app/core/network/connectivity_service.dart';
import 'package:ema_mobile_app/core/utils/logger.dart';

abstract class IProductRepository {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductById(String id);
  Future<List<ProductModel>> searchProducts(String query);
}

class ProductRepository implements IProductRepository {
  final ApiClient apiClient;
  final HiveService hiveService;
  final ConnectivityService connectivityService;

  ProductRepository({
    required this.apiClient,
    required this.hiveService,
    required this.connectivityService,
  });

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final isConnected = await connectivityService.isConnected();

      if (isConnected) {
        // Fetch from API
        final response = await apiClient.get('/products');
        final products = (response.data['data'] as List)
            .map((p) => ProductModel.fromJson(p))
            .toList();

        // Cache locally
        for (var product in products) {
          await hiveService.saveProduct(product.id, product.toJson());
        }

        return products;
      } else {
        // Return cached data
        final cachedProducts = await hiveService.getAllProducts();
        return cachedProducts
            .map((p) => ProductModel.fromJson(p.cast<String, dynamic>()))
            .toList();
      }
    } catch (e) {
      AppLogger.error('Error fetching products: $e');
      // Fallback to cached data
      final cachedProducts = await hiveService.getAllProducts();
      return cachedProducts
          .map((p) => ProductModel.fromJson(p.cast<String, dynamic>()))
          .toList();
    }
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    try {
      final isConnected = await connectivityService.isConnected();

      if (isConnected) {
        final response = await apiClient.get('/products/$id');
        final product = ProductModel.fromJson(response.data['data']);
        await hiveService.saveProduct(id, product.toJson());
        return product;
      } else {
        final cached = await hiveService.getProduct(id);
        if (cached != null) {
          return ProductModel.fromJson(cached.cast<String, dynamic>());
        }
        throw Exception('No cached product found');
      }
    } catch (e) {
      AppLogger.error('Error fetching product $id: $e');
      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final isConnected = await connectivityService.isConnected();

      if (isConnected) {
        final response = await apiClient.get('/products/search?q=$query');
        return (response.data['data'] as List)
            .map((p) => ProductModel.fromJson(p))
            .toList();
      } else {
        // Local search in cached products
        final allProducts = await hiveService.getAllProducts();
        return allProducts
            .map((p) => ProductModel.fromJson(p.cast<String, dynamic>()))
            .where((p) =>
                p.name.toLowerCase().contains(query.toLowerCase()) ||
                p.category.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    } catch (e) {
      AppLogger.error('Error searching products: $e');
      rethrow;
    }
  }
}
