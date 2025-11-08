import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants.dart';
import '../../core/errors/exceptions.dart';
import '../models/cart_item_model.dart';
import '../models/order_model.dart';

class LocalStorage {
  final SharedPreferences sharedPreferences;

  LocalStorage(this.sharedPreferences);

  Future<bool> saveThemePreference(bool isDarkMode) async {
    return await sharedPreferences.setBool(Constants.themeKey, isDarkMode);
  }

  bool getThemePreference() {
    return sharedPreferences.getBool(Constants.themeKey) ?? false;
  }

  Future<bool> saveAuthToken(String token) async {
    return await sharedPreferences.setString(Constants.authTokenKey, token);
  }

  String? getAuthToken() {
    return sharedPreferences.getString(Constants.authTokenKey);
  }

  Future<bool> clearAuthToken() async {
    return await sharedPreferences.remove(Constants.authTokenKey);
  }

  Future<bool> saveUserName(String name) async {
    return await sharedPreferences.setString('user_name', name);
  }

  String? getUserName() {
    return sharedPreferences.getString('user_name');
  }

  Future<bool> saveUserEmail(String email) async {
    return await sharedPreferences.setString('user_email', email);
  }

  String? getUserEmail() {
    return sharedPreferences.getString('user_email');
  }

  Future<bool> saveCartItems(List<CartItem> cartItems) async {
    try {
      final List<String> cartJson = cartItems
          .map((item) => json.encode(item.toJson()))
          .toList();
      return await sharedPreferences.setStringList(
        Constants.cartItemsKey,
        cartJson,
      );
    } catch (e) {
      throw CacheException('Failed to save cart items: $e');
    }
  }

  List<CartItem> getCartItems() {
    try {
      final List<String>? cartJson = sharedPreferences.getStringList(
        Constants.cartItemsKey,
      );
      if (cartJson == null) return [];

      return cartJson
          .map((item) => CartItem.fromJson(json.decode(item)))
          .toList();
    } catch (e) {
      throw CacheException('Failed to load cart items: $e');
    }
  }

  Future<bool> saveOrders(List<Order> orders) async {
    try {
      final List<String> ordersJson = orders
          .map((order) => json.encode(order.toJson()))
          .toList();
      return await sharedPreferences.setStringList(
        Constants.ordersKey,
        ordersJson,
      );
    } catch (e) {
      throw CacheException('Failed to save orders: $e');
    }
  }

  List<Order> getOrders() {
    try {
      final List<String>? ordersJson = sharedPreferences.getStringList(
        Constants.ordersKey,
      );
      if (ordersJson == null) return [];

      return ordersJson
          .map((order) => Order.fromJson(json.decode(order)))
          .toList();
    } catch (e) {
      throw CacheException('Failed to load orders: $e');
    }
  }
}
