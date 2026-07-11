import 'package:ema_mobile_app/data/datasources/local/hive_service.dart';
import 'package:ema_mobile_app/data/models/cart_item_model.dart';
import 'package:ema_mobile_app/data/models/product_model.dart';

abstract class ICartRepository {
  Future<void> addToCart(ProductModel product, int quantity);
  Future<void> removeFromCart(String itemId);
  Future<List<CartItemModel>> getCartItems();
  Future<void> clearCart();
  Future<double> getCartTotal();
}

class CartRepository implements ICartRepository {
  final HiveService hiveService;

  CartRepository({required this.hiveService});

  @override
  Future<void> addToCart(ProductModel product, int quantity) async {
    final cartItem = CartItemModel(
      id: product.id,
      product: product,
      quantity: quantity,
      totalPrice: product.price * quantity,
    );
    await hiveService.addToCart(product.id, cartItem.toJson());
  }

  @override
  Future<void> removeFromCart(String itemId) async {
    await hiveService.removeFromCart(itemId);
  }

  @override
  Future<List<CartItemModel>> getCartItems() async {
    final items = await hiveService.getCartItems();
    return items
        .map((item) => CartItemModel.fromJson(item.cast<String, dynamic>()))
        .toList();
  }

  @override
  Future<void> clearCart() async {
    await hiveService.clearCart();
  }

  @override
  Future<double> getCartTotal() async {
    final items = await getCartItems();
    return items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }
}
