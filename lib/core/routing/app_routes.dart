class AppRoutes {
  AppRoutes._();

  // Splash & onboarding
  static const String splash = '/';
  static const String onboarding = '/onboarding';

  // Auth
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyOtp = '/verify-otp';
  static const String forgotPassword = '/forgot-password';
  static const String newPassword = '/new-password';
  static const String authSuccess = '/auth-success';

  // Home shell
  static const String home = '/home';

  // Location
  static const String addAddress = '/location/add';
  static const String savedAddresses = '/location/saved';

  // Restaurants
  static const String restaurants = '/restaurants';
  static const String restaurantDetails = '/restaurants/:id';
  static const String restaurantProduct = '/restaurants/:id/products/:productId';

  // Supermarket
  static const String supermarket = '/supermarket';
  static const String supermarketProducts = '/supermarket/:id/products';
  static const String supermarketProduct = '/supermarket/products/:productId';

  // Beauty
  static const String beauty = '/beauty';
  static const String beautyProducts = '/beauty/:id/products';
  static const String beautyProduct = '/beauty/products/:productId';

  // Marketplace
  static const String marketplace = '/marketplace';
  static const String marketplaceProduct = '/marketplace/products/:productId';
  static const String addProduct = '/marketplace/add';
  static const String marketplaceCamera = '/marketplace/camera';

  // Cart & orders
  static const String cart = '/cart';
  static const String orderType = '/orders/type';
  static const String checkout = '/orders/checkout';
  static const String orders = '/orders';
  static const String orderDetails = '/orders/:id';

  // Reviews & favorites
  static const String customerReviews = '/reviews/:id';
  static const String favorites = '/favorites';

  // Profile
  static const String profile = '/profile';
}
