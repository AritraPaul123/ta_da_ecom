import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../core/constants.dart';
import '../../core/errors/exceptions.dart';
import '../models/product_model.dart';

class ApiService {
  final http.Client client;

  ApiService({http.Client? client}) : client = client ?? http.Client();

  Future<List<Product>> getProducts() async {
    try {
      final response = await client.get(
        Uri.parse('${Constants.baseUrl}/products'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Product.fromJson(json)).toList();
      } else {
        throw ServerException(
          'Failed to load products: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw NetworkException('Failed to connect to the network: $e');
    }
  }

  Future<Product> getProduct(int id) async {
    try {
      final response = await client.get(
        Uri.parse('${Constants.baseUrl}/products/$id'),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return Product.fromJson(jsonData);
      } else {
        throw ServerException('Failed to load product: ${response.statusCode}');
      }
    } catch (e) {
      throw NetworkException('Failed to connect to the network: $e');
    }
  }

  Future<List<String>> getCategories() async {
    try {
      final response = await client.get(
        Uri.parse('${Constants.baseUrl}/products/categories'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.cast<String>().toList();
      } else {
        throw ServerException(
          'Failed to load categories: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw NetworkException('Failed to connect to the network: $e');
    }
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final response = await client.get(
        Uri.parse('${Constants.baseUrl}/products/category/$category'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Product.fromJson(json)).toList();
      } else {
        throw ServerException(
          'Failed to load products by category: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw NetworkException('Failed to connect to the network: $e');
    }
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await client.post(
        Uri.parse('${Constants.baseUrl}/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'username': username, 'password': password}),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return jsonData;
      } else {
        throw AuthException('Login failed: ${response.statusCode}');
      }
    } catch (e) {
      throw NetworkException('Failed to connect to the network: $e');
    }
  }
}
