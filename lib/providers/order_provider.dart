import 'package:flutter/material.dart';

import '../controllers/order_controller.dart';
import '../data/models/cart_item_model.dart';
import '../data/models/order_model.dart';

enum OrderState { idle, loading, error }

class OrderProvider extends ChangeNotifier {
  final OrderController orderController;

  OrderState _state = OrderState.idle;
  String? _error;

  OrderProvider(this.orderController);

  OrderState get state => _state;
  String? get error => _error;

  List<Order> get orders => orderController.orders;

  Future<Order> createOrder({
    required List<CartItem> cartItems,
    required double totalAmount,
    required String shippingName,
    required String shippingPhone,
    required String shippingAddress,
  }) async {
    _state = OrderState.loading;
    _error = null;
    notifyListeners();

    try {
      final order = await orderController.createOrder(
        cartItems: cartItems,
        totalAmount: totalAmount,
        shippingName: shippingName,
        shippingPhone: shippingPhone,
        shippingAddress: shippingAddress,
      );
      _state = OrderState.idle;
      notifyListeners();
      return order;
    } catch (e) {
      _error = 'Failed to create order';
      _state = OrderState.error;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> loadOrders() async {
    try {
      await orderController.loadOrders();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load orders';
      _state = OrderState.error;
      notifyListeners();
    }
  }

  void updateOrderStatus(String orderId, OrderStatus status) {
    orderController.updateOrderStatus(orderId, status);
    notifyListeners();
  }

  void removeOrder(Order order) {
    orderController.removeOrder(order);
    notifyListeners();
  }
}
