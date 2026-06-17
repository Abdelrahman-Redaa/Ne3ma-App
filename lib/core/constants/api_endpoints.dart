class ApiEndpoints {
  ApiEndpoints._();

  // Account
  static const String signUp = '/Api/Account/SignUp';
  static const String signIn = '/Api/Account/SignIn';
  static const String confirmEmail = '/Api/Account/ConfirmEmail';
  static const String resendEmail = '/Api/Account/ResendEmail';
  static const String forgetPassword = '/Api/Account/ForgetPassword';
  static const String resetPassword = '/Api/Account/ResetPasword';

  // Profile
  static const String profileInfo = '/Api/Profile/info';
  static const String profileImpactStats = '/Api/Profile/impactstats';

  // Addresses
  static const String addresses = '/Api/Addresses';

  // Catalog
  static const String mainSections = '/Api/MainSection';
  static const String nearBranches = '/Api/Branch/NearBranches';
  static String branch(int id) => '/Api/Branch/$id';
  static String branchCategories(int branchId) => '/Api/Category/$branchId';
  static String branchItems(int branchId) => '/Api/Item/BranchItems/$branchId';
  static String item(int id) => '/Api/Item/$id';

  // Favorites
  static const String favorites = '/Api/Favorite';

  // Reviews
  static const String reviews = '/Api/Reviews';
  static const String reviewStories = '/Api/Reviews/stories';
  static String branchReviews(int branchId) =>
      '/Api/Reviews/branch/$branchId/Reviews';

  // User market
  static const String userMarket = '/Api/UserMarket';
  static const String myProducts = '/Api/UserMarket/MyProducts';
  static String userMarketProduct(int id) => '/Api/UserMarket/MyProducts/$id';
  static String deleteUserMarketProduct(int id) => '/Api/UserMarket/$id';

  // Basket
  static const String basket = '/Api/Basket';

  // Orders
  static const String orders = '/Api/Orders';
  static const String deliveryMethods = '/Api/Orders/deliveryMethod';
}
