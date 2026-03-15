import 'package:flutter/material.dart';

import '../../models/product_model.dart';
import '../../pages/cart_page.dart';
import '../../pages/discover_page.dart';
import '../../pages/product_detail_page.dart';
import 'app_routes.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const DiscoverPage(),
          settings: settings,
        );

      case AppRoutes.productDetail:
        final args = settings.arguments as Product;
        return MaterialPageRoute(
          builder: (_) => ProductDetailPage(product: args),
          settings: settings,
        );

      case AppRoutes.cart:
        return MaterialPageRoute(
          builder: (_) => const CartPage(),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
          settings: settings,
        );
    }
  }

  static Future<dynamic>? navigateToHome() {
    return navigatorKey.currentState?.pushNamed(AppRoutes.home);
  }

  static Future<dynamic>? navigateToProductDetail(Product product) {
    return navigatorKey.currentState?.pushNamed(
      AppRoutes.productDetail,
      arguments: product,
    );
  }

  static Future<dynamic>? navigateToCart() {
    return navigatorKey.currentState?.pushNamed(AppRoutes.cart);
  }

  static void popRoute() {
    navigatorKey.currentState?.pop();
  }
}
