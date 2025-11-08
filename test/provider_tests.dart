// Unit tests for providers

import 'package:flutter_test/flutter_test.dart';
import 'package:ta_da_ecom/data/models/product_model.dart';
import 'package:ta_da_ecom/data/models/cart_item_model.dart';

void main() {
  group('CartItem Model Tests', () {
    test('CartItem calculates total price correctly', () {
      final rating = Rating(rate: 4.5, count: 100);
      final product = Product(
        id: 1,
        title: 'Test Product',
        price: 29.99,
        description: 'A test product',
        category: 'test',
        image: 'https://example.com/image.jpg',
        rating: rating,
      );
      final cartItem = CartItem(product: product, quantity: 3);

      expect(cartItem.totalPrice, 89.97);
    });

    test('CartItem quantity can be updated', () {
      final rating = Rating(rate: 4.5, count: 100);
      final product = Product(
        id: 1,
        title: 'Test Product',
        price: 29.99,
        description: 'A test product',
        category: 'test',
        image: 'https://example.com/image.jpg',
        rating: rating,
      );
      final cartItem = CartItem(product: product, quantity: 1);

      cartItem.quantity = 5;

      expect(cartItem.quantity, 5);
      expect(cartItem.totalPrice, 149.95);
    });
  });
}
