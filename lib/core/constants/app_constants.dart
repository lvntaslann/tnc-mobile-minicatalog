class AppConstants {
  // API
  static const String baseUrl = 'https://www.wantapi.com';
  static const String productsEndpoint = '/products.php';
  
  // hata mesajı
  static const String errorLoadingProducts = 'Error loading products. Please try again.';
  static const String errorNetworkConnection = 'Network connection error. Using local data.';
  static const String errorEmptyCart = 'Your cart is empty';
  static const String errorNoFavorites = 'No favorites yet';
  static const String errorProductNotFound = 'Product not found';
  
  // başarı mesajı
  static const String successAddedToCart = 'Added to cart!';

  
  // UI
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusSmall = 8.0;
  static const double defaultPadding = 16.0;
  static const double defaultSpacing = 8.0;
}
