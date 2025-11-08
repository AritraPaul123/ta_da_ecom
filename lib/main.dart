import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'app/app_router.dart';
import 'app/themes/app_theme.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/order_provider.dart';
import 'data/services/local_storage.dart';
import 'data/services/api_service.dart';
import 'controllers/auth_controller.dart';
import 'controllers/product_controller.dart';
import 'controllers/cart_controller.dart';
import 'controllers/order_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localStorage = LocalStorage(await SharedPreferences.getInstance());
  final apiService = ApiService(client: http.Client());

  final authController = AuthController(
    apiService: apiService,
    localStorage: localStorage,
  );

  final productController = ProductController(apiService: apiService);

  final cartController = CartController(localStorage: localStorage);

  final orderController = OrderController(localStorage: localStorage);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(localStorage)..loadThemePreference(),
        ),
        ChangeNotifierProvider(create: (_) => AuthProvider(authController)),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(productController)..loadProducts(),
        ),
        ChangeNotifierProvider(
          create: (_) => CartProvider(cartController)..loadCart(),
        ),
        ChangeNotifierProvider(
          create: (_) => OrderProvider(orderController)..loadOrders(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'FakeStore Flutter',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.isDarkMode
              ? ThemeMode.dark
              : ThemeMode.light,
          debugShowCheckedModeBanner: false,
          onGenerateRoute: AppRouter.generateRoute,
          initialRoute: AppRouter.splash,
        );
      },
    );
  }
}
