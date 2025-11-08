import 'package:flutter/material.dart';

import '../controllers/cart_controller.dart';
import '../data/models/cart_item_model.dart';
import '../data/models/product_model.dart';

enum CartState { idle, loading, error }

class CartProvider extends ChangeNotifier {
  final CartController cartController;

  CartState _state = CartState.idle;
  String? _error;

  CartProvider(this.cartController);

  CartState get state => _state;
  String? get error => _error;

  List<CartItem> get cartItems => cartController.cartItems;
  double get totalAmount => cartController.totalAmount;
  int get totalItems => cartController.totalItems;

  Future<void> addToCart(Product product) async {
    _state = CartState.loading;
    _error = null;
    notifyListeners();

    try {
      cartController.addToCart(product);
      _state = CartState.idle;
    } catch (e) {
      _error = 'Failed to add item to cart';
      _state = CartState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> removeFromCart(int productId) async {
    _state = CartState.loading;
    _error = null;
    notifyListeners();

    try {
      cartController.removeFromCart(productId);
      _state = CartState.idle;
    } catch (e) {
      _error = 'Failed to remove item from cart';
      _state = CartState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> updateQuantity(int productId, int quantity) async {
    _state = CartState.loading;
    _error = null;
    notifyListeners();

    try {
      cartController.updateQuantity(productId, quantity);
      _state = CartState.idle;
    } catch (e) {
      _error = 'Failed to update item quantity';
      _state = CartState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> clearCart() async {
    _state = CartState.loading;
    _error = null;
    notifyListeners();

    try {
      cartController.clearCart();
      _state = CartState.idle;
    } catch (e) {
      _error = 'Failed to clear cart';
      _state = CartState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadCart() async {
    try {
      await cartController.loadCart();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load cart';
      _state = CartState.error;
      notifyListeners();
    }
  }
}
