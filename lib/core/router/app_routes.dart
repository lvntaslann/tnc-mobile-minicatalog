class AppRoutes {
  static const String home = '/';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
}

class RouteArguments {
  final String requestType;
  final dynamic arguments;

  RouteArguments({
    required this.requestType,
    this.arguments,
  });
}
