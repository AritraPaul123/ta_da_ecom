import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/order_provider.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/error_retry.dart';
import '../shared/bottom_nav_bar.dart';
import 'order_item_widget.dart';
import '../auth/profile_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  int _currentIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OrdersContent(),
      bottomNavigationBar: BottomNavBar(currentIndex: _currentIndex),
    );
  }
}

class OrdersContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, child) {
          switch (orderProvider.state) {
            case OrderState.loading:
              return const Center(child: CircularProgressIndicator());
            case OrderState.error:
              return ErrorRetry(
                message: orderProvider.error ?? 'An error occurred',
                onRetry: orderProvider.loadOrders,
              );
            case OrderState.idle:
              if (orderProvider.orders.isEmpty) {
                return const EmptyState(
                  icon: Icons.shopping_bag_outlined,
                  title: 'No orders yet',
                  message: 'Your orders will appear here',
                );
              }

              final sortedOrders = List.of(orderProvider.orders)
                ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: sortedOrders.length,
                itemBuilder: (context, index) {
                  return OrderItemWidget(order: sortedOrders[index]);
                },
              );
          }
        },
      ),
    );
  }
}
