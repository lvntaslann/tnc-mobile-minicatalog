class WantApiConfig {
  static const String baseUrl = 'https://www.wantapi.com';
  static const String productsPath = '/products.php';

  static bool get isConfigured => baseUrl.isNotEmpty;

  static Uri get productsUri => Uri.parse('$baseUrl$productsPath');

  static Map<String, String> get headers {
    return {'Accept': 'application/json', 'Content-Type': 'application/json'};
  }
}