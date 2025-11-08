import '../data/models/cart_item_model.dart';
import '../data/models/product_model.dart';
import '../data/services/local_storage.dart';

class CartController {
  final LocalStorage localStorage;
  List<CartItem> _cartItems = [];

  CartController({required this.localStorage}) {
    loadCart();
  }

  List<CartItem> get cartItems => _cartItems;

  double get totalAmount {
    return _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  int get totalItems {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  Future<void> loadCart() async {
    try {
      _cartItems = localStorage.getCartItems();
    } catch (e) {
      _cartItems = [];
    }
  }

  Future<void> saveCart() async {
    await localStorage.saveCartItems(_cartItems);
  }

  void addToCart(Product product) {
    final existingItemIndex = _cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingItemIndex >= 0) {
      _cartItems[existingItemIndex].quantity += 1;
    } else {
      _cartItems.add(CartItem(product: product, quantity: 1));
    }

    saveCart();
  }

  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    saveCart();
  }

  void updateQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      _cartItems[index].quantity = quantity;
      saveCart();
    }
  }

  void clearCart() {
    _cartItems.clear();
    saveCart();
  }
}
