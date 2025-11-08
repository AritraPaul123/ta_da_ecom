// Unit tests for models

import 'package:flutter_test/flutter_test.dart';
import 'package:ta_da_ecom/data/models/product_model.dart';
import 'package:ta_da_ecom/data/models/cart_item_model.dart';

void main() {
  group('Product Model Tests', () {
    test('Product model can be created from JSON', () {
      final json = {
        'id': 1,
        'title': 'Test Product',
        'price': 29.99,
        'description': 'A test product',
        'category': 'test',
        'image': 'https://example.com/image.jpg',
        'rating': {'rate': 4.5, 'count': 100},
      };

      final product = Product.fromJson(json);

      expect(product.id, 1);
      expect(product.title, 'Test Product');
      expect(product.price, 29.99);
      expect(product.description, 'A test product');
      expect(product.category, 'test');
      expect(product.image, 'https://example.com/image.jpg');
      expect(product.rating.rate, 4.5);
      expect(product.rating.count, 100);
    });

    test('Product model can be converted to JSON', () {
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

      final json = product.toJson();

      expect(json['id'], 1);
      expect(json['title'], 'Test Product');
      expect(json['price'], 29.99);
      expect(json['description'], 'A test product');
      expect(json['category'], 'test');
      expect(json['image'], 'https://example.com/image.jpg');
      expect(json['rating']['rate'], 4.5);
      expect(json['rating']['count'], 100);
    });
  });

  group('CartItem Model Tests', () {
    test('CartItem model can be created from JSON', () {
      final json = {
        'product': {
          'id': 1,
          'title': 'Test Product',
          'price': 29.99,
          'description': 'A test product',
          'category': 'test',
          'image': 'https://example.com/image.jpg',
          'rating': {'rate': 4.5, 'count': 100},
        },
        'quantity': 2,
      };

      final cartItem = CartItem.fromJson(json);

      expect(cartItem.product.id, 1);
      expect(cartItem.quantity, 2);
      expect(cartItem.totalPrice, 59.98);
    });

    test('CartItem model can be converted to JSON', () {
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
      final cartItem = CartItem(product: product, quantity: 2);

      final json = cartItem.toJson();

      expect(json['product']['id'], 1);
      expect(json['quantity'], 2);
    });
  });
}
