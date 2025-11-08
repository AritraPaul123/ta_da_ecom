import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';

import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../core/utils/responsive.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/error_retry.dart';
import '../../widgets/common/search_bar.dart';
import '../../widgets/common/filter_sheet.dart';
import '../shared/bottom_nav_bar.dart';
import 'product_tile.dart';
import '../auth/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeContent(),
      bottomNavigationBar: BottomNavBar(currentIndex: _currentIndex),
    );
  }
}

class HomeContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final padding = Responsive.getPadding(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FakeStore'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(context: context, delegate: CustomSearchDelegate());
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => const FilterSheet(),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: Consumer<ProductProvider>(
              builder: (context, productProvider, child) {
                if (productProvider.state == ProductState.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: padding),
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: productProvider.selectedCategory == null,
                      onSelected: (_) {
                        productProvider.setSelectedCategory(null);
                      },
                    ),
                    const SizedBox(width: 10),
                    ...productProvider.productController.categories.map((
                      category,
                    ) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: ChoiceChip(
                          label: Text(category),
                          selected:
                              productProvider.selectedCategory == category,
                          onSelected: (_) {
                            productProvider.setSelectedCategory(category);
                          },
                        ),
                      );
                    }).toList(),
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: Consumer<ProductProvider>(
              builder: (context, productProvider, child) {
                switch (productProvider.state) {
                  case ProductState.loading:
                    return const Center(child: CircularProgressIndicator());
                  case ProductState.error:
                    return ErrorRetry(
                      message: productProvider.error ?? 'An error occurred',
                      onRetry: productProvider.loadProducts,
                    );
                  case ProductState.idle:
                    if (productProvider.filteredProducts.isEmpty) {
                      return const EmptyState(
                        icon: Icons.shopping_bag_outlined,
                        title: 'No products found',
                        message: 'Try changing your filters',
                      );
                    }

                    return AnimationLimiter(
                      child: GridView.builder(
                        padding: EdgeInsets.all(padding),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: Responsive.getGridCount(context),
                          crossAxisSpacing: padding,
                          mainAxisSpacing: padding,
                          childAspectRatio: 0.7,
                        ),
                        itemCount: productProvider.filteredProducts.length,
                        itemBuilder: (context, index) {
                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            duration: const Duration(milliseconds: 375),
                            columnCount: Responsive.getGridCount(context),
                            child: ScaleAnimation(
                              child: FadeInAnimation(
                                child: ProductTile(
                                  product:
                                      productProvider.filteredProducts[index],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Consumer<CartProvider>(
        builder: (context, cartProvider, child) {
          if (cartProvider.totalItems > 0) {
            return FloatingActionButton(
              onPressed: () {
                Navigator.pushNamed(context, '/cart');
              },
              child: Badge(
                label: Text(cartProvider.totalItems.toString()),
                child: const Icon(Icons.shopping_cart),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
