import '../core/errors/exceptions.dart';
import '../data/models/product_model.dart';
import '../data/services/api_service.dart';

class ProductController {
  final ApiService apiService;
  List<Product> _products = [];
  List<String> _categories = [];

  ProductController({required this.apiService});

  List<Product> get products => _products;
  List<String> get categories => _categories;

  Future<void> loadProducts() async {
    try {
      _products = await apiService.getProducts();
    } on NetworkException {
      rethrow;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to load products: $e');
    }
  }

  Future<Product> getProduct(int id) async {
    try {
      return await apiService.getProduct(id);
    } on NetworkException {
      rethrow;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to load product: $e');
    }
  }

  Future<void> loadCategories() async {
    try {
      _categories = await apiService.getCategories();
    } on NetworkException {
      rethrow;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to load categories: $e');
    }
  }

  List<Product> filterProducts({
    String? category,
    double? minPrice,
    double? maxPrice,
    String? searchQuery,
  }) {
    List<Product> filtered = _products;

    if (category != null && category.isNotEmpty) {
      filtered = filtered
          .where((product) => product.category == category)
          .toList();
    }

    if (minPrice != null) {
      filtered = filtered
          .where((product) => product.price >= minPrice)
          .toList();
    }

    if (maxPrice != null) {
      filtered = filtered
          .where((product) => product.price <= maxPrice)
          .toList();
    }

    if (searchQuery != null && searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (product) =>
                product.title.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ) ||
                product.description.toLowerCase().contains(
                  searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }

    return filtered;
  }

  List<Product> sortProducts(List<Product> products, String sortBy) {
    switch (sortBy) {
      case 'price_asc':
        return products..sort((a, b) => a.price.compareTo(b.price));
      case 'price_desc':
        return products..sort((a, b) => b.price.compareTo(a.price));
      case 'rating':
        return products..sort((a, b) => b.rating.rate.compareTo(a.rating.rate));
      default:
        return products;
    }
  }
}
