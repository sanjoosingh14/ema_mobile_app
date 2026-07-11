import 'package:flutter/foundation.dart';
import 'package:ema_mobile_app/data/models/cart_item_model.dart';
import 'package:ema_mobile_app/data/models/product_model.dart';
import 'package:ema_mobile_app/data/repositories/cart_repository.dart';

class CartProvider extends ChangeNotifier {
  final CartRepository _repository;

  CartProvider(this._repository);

  List<CartItemModel> _cartItems = [];
  double _cartTotal = 0.0;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<CartItemModel> get cartItems => _cartItems;
  double get cartTotal => _cartTotal;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get itemCount => _cartItems.length;

  // Methods
  Future<void> addToCart(ProductModel product, int quantity) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.addToCart(product, quantity);
      await _refreshCart();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removeFromCart(String itemId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.removeFromCart(itemId);
      await _refreshCart();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _refreshCart() async {
    _cartItems = await _repository.getCartItems();
    _cartTotal = await _repository.getCartTotal();
  }

  Future<void> loadCartItems() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _refreshCart();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> clearCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.clearCart();
      _cartItems = [];
      _cartTotal = 0.0;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
