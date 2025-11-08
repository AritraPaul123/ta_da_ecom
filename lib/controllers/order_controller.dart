import 'dart:math';
import '../data/models/cart_item_model.dart';
import '../data/models/order_model.dart';
import '../data/services/local_storage.dart';

class OrderController {
  final LocalStorage localStorage;
  List<Order> _orders = [];

  OrderController({required this.localStorage}) {
    loadOrders();
  }

  List<Order> get orders => _orders;

  Future<void> loadOrders() async {
    try {
      _orders = localStorage.getOrders();

      _setOrderStatuses();
    } catch (e) {
      _orders = [];
    }
  }

  Future<void> saveOrders() async {
    await localStorage.saveOrders(_orders);
  }

  Future<Order> createOrder({
    required List<CartItem> cartItems,
    required double totalAmount,
    required String shippingName,
    required String shippingPhone,
    required String shippingAddress,
  }) async {
    final order = Order(
      id: 'ORDER-${DateTime.now().millisecondsSinceEpoch}-${Random().nextInt(1000)}',
      items: cartItems,
      totalAmount: totalAmount,
      createdAt: DateTime.now(),
      shippingName: shippingName,
      shippingPhone: shippingPhone,
      shippingAddress: shippingAddress,
      status: OrderStatus.pending,
    );

    _orders.add(order);
    await saveOrders();

    Future.delayed(const Duration(seconds: 5), () {
      updateOrderStatus(order.id, OrderStatus.processing);
    });

    Future.delayed(const Duration(seconds: 15), () {
      updateOrderStatus(order.id, OrderStatus.delivered);
    });

    return order;
  }

  void updateOrderStatus(String orderId, OrderStatus status) {
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index >= 0) {
      _orders[index].status = status;
      saveOrders();
    }
  }

  void removeOrder(Order order) {
    _orders.remove(order);
    saveOrders();
  }

  void _setOrderStatuses() {
    for (int i = 0; i < _orders.length; i++) {
      if (i % 3 == 0) {
        _orders[i].status = OrderStatus.pending;
      } else if (i % 3 == 1) {
        _orders[i].status = OrderStatus.processing;
      } else {
        _orders[i].status = OrderStatus.delivered;
      }
    }
    saveOrders();
  }
}
