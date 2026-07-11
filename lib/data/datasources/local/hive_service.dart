import 'package:hive_flutter/hive_flutter.dart';
import 'package:ema_mobile_app/core/constants/app_constants.dart';
import 'package:ema_mobile_app/core/utils/logger.dart';

class HiveService {
  late Box<Map<dynamic, dynamic>> productsBox;
  late Box<Map<dynamic, dynamic>> cartBox;
  late Box<Map<dynamic, dynamic>> usersBox;
  late Box<Map<dynamic, dynamic>> cacheBox;

  Future<void> initializeBoxes() async {
    try {
      productsBox = await Hive.openBox<Map<dynamic, dynamic>>(
        AppConstants.productsBoxName,
      );
      cartBox = await Hive.openBox<Map<dynamic, dynamic>>(
        AppConstants.cartBoxName,
      );
      usersBox = await Hive.openBox<Map<dynamic, dynamic>>(
        AppConstants.usersBoxName,
      );
      cacheBox = await Hive.openBox<Map<dynamic, dynamic>>(
        AppConstants.cacheBoxName,
      );
      AppLogger.info('Hive boxes initialized successfully');
    } catch (e) {
      AppLogger.error('Error initializing Hive boxes: $e');
      rethrow;
    }
  }

  // Products Operations
  Future<void> saveProduct(String id, Map<String, dynamic> product) async {
    await productsBox.put(id, product);
  }

  Future<Map<dynamic, dynamic>?> getProduct(String id) async {
    return productsBox.get(id);
  }

  Future<List<Map<dynamic, dynamic>>> getAllProducts() async {
    return productsBox.values.toList().cast<Map<dynamic, dynamic>>();
  }

  Future<void> clearProducts() async {
    await productsBox.clear();
  }

  // Cart Operations
  Future<void> addToCart(String itemId, Map<String, dynamic> cartItem) async {
    await cartBox.put(itemId, cartItem);
  }

  Future<void> removeFromCart(String itemId) async {
    await cartBox.delete(itemId);
  }

  Future<List<Map<dynamic, dynamic>>> getCartItems() async {
    return cartBox.values.toList().cast<Map<dynamic, dynamic>>();
  }

  Future<void> clearCart() async {
    await cartBox.clear();
  }

  // User Operations
  Future<void> saveUser(String userId, Map<String, dynamic> user) async {
    await usersBox.put(userId, user);
  }

  Future<Map<dynamic, dynamic>?> getUser(String userId) async {
    return usersBox.get(userId);
  }

  Future<void> clearUser() async {
    await usersBox.clear();
  }
}
