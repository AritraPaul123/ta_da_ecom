import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/cart_provider.dart';
import '../../providers/order_provider.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/home',
              (route) => false,
            );
            break;
          case 1:
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/cart',
              (route) => false,
            );
            break;
          case 2:
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/orders',
              (route) => false,
            );
            break;
          case 3:
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/profile',
              (route) => false,
            );
            break;
        }
      },
      type: BottomNavigationBarType.fixed,
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
          icon: Consumer<CartProvider>(
            builder: (context, cartProvider, child) {
              if (cartProvider.totalItems > 0) {
                return Badge(
                  label: Text(cartProvider.totalItems.toString()),
                  child: const Icon(Icons.shopping_cart),
                );
              }
              return const Icon(Icons.shopping_cart);
            },
          ),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: Consumer<OrderProvider>(
            builder: (context, orderProvider, child) {
              if (orderProvider.orders.isNotEmpty) {
                return Badge(
                  label: Text(orderProvider.orders.length.toString()),
                  child: const Icon(Icons.shopping_bag),
                );
              }
              return const Icon(Icons.shopping_bag);
            },
          ),
          label: 'Orders',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
