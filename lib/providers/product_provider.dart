import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';
import '../core/errors/exceptions.dart';
import '../data/models/product_model.dart';

enum ProductState { idle, loading, error }

class ProductProvider extends ChangeNotifier {
  final ProductController productController;

  ProductState _state = ProductState.idle;
  String? _error;
  List<Product> _filteredProducts = [];
  String? _selectedCategory;
  double? _minPrice;
  double? _maxPrice;
  String? _searchQuery;
  String _sortBy = 'default';

  ProductProvider(this.productController) {
    _filteredProducts = productController.products;
  }

  ProductState get state => _state;
  String? get error => _error;
  List<Product> get filteredProducts => _filteredProducts;
  String? get selectedCategory => _selectedCategory;
  double? get minPrice => _minPrice;
  double? get maxPrice => _maxPrice;
  String? get searchQuery => _searchQuery;
  String get sortBy => _sortBy;

  Future<void> loadProducts() async {
    _state = ProductState.loading;
    _error = null;
    notifyListeners();

    try {
      await productController.loadProducts();
      await productController.loadCategories();
      _filteredProducts = productController.products;
      _state = ProductState.idle;
    } on NetworkException catch (e) {
      _error = e.message;
      _state = ProductState.error;
    } on ServerException catch (e) {
      _error = e.message;
      _state = ProductState.error;
    } catch (e) {
      _error = 'An unexpected error occurred';
      _state = ProductState.error;
    } finally {
      notifyListeners();
    }
  }

  void filterAndSortProducts() {
    _state = ProductState.loading;
    notifyListeners();

    try {
      _filteredProducts = productController.filterProducts(
        category: _selectedCategory,
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        searchQuery: _searchQuery,
      );

      _filteredProducts = productController.sortProducts(
        _filteredProducts,
        _sortBy,
      );

      _state = ProductState.idle;
    } catch (e) {
      _error = 'Failed to filter products';
      _state = ProductState.error;
    } finally {
      notifyListeners();
    }
  }

  void setSelectedCategory(String? category) {
    _selectedCategory = category;
    filterAndSortProducts();
  }

  void setPriceRange(double? min, double? max) {
    _minPrice = min;
    _maxPrice = max;
    filterAndSortProducts();
  }

  void setSearchQuery(String? query) {
    _searchQuery = query;
    filterAndSortProducts();
  }

  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    filterAndSortProducts();
  }

  void clearFilters() {
    _selectedCategory = null;
    _minPrice = null;
    _maxPrice = null;
    _searchQuery = null;
    _sortBy = 'default';
    _filteredProducts = productController.products;
    notifyListeners();
  }
}
