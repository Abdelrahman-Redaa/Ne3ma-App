import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/auth_success_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/new_password_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/verify_otp_page.dart';
import '../../features/beauty/presentation/pages/beauty_page.dart';
import '../../features/beauty/presentation/pages/beauty_product_page.dart';
import '../../features/beauty/presentation/pages/beauty_products_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/favorites/presentation/pages/favorites_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/location/presentation/pages/add_address_page.dart';
import '../../features/location/presentation/pages/saved_addresses_page.dart';
import '../../features/marketplace/presentation/pages/add_product_page.dart';
import '../../features/marketplace/presentation/pages/marketplace_camera_page.dart';
import '../../features/marketplace/presentation/pages/marketplace_page.dart';
import '../../features/marketplace/presentation/pages/marketplace_product_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/orders/presentation/pages/checkout_page.dart';
import '../../features/orders/presentation/pages/order_details_page.dart';
import '../../features/orders/presentation/pages/order_type_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/restaurants/presentation/pages/restaurant_details_page.dart';
import '../../features/restaurants/presentation/pages/restaurant_product_page.dart';
import '../../features/restaurants/presentation/pages/restaurants_page.dart';
import '../../features/reviews/presentation/pages/customer_reviews_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/supermarket/presentation/pages/supermarket_page.dart';
import '../../features/supermarket/presentation/pages/supermarket_product_page.dart';
import '../../features/supermarket/presentation/pages/supermarket_products_page.dart';
import 'app_routes.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: AppRoutes.verifyOtp,
        builder: (context, state) => const VerifyOtpPage(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: AppRoutes.newPassword,
        builder: (context, state) => const NewPasswordPage(),
      ),
      GoRoute(
        path: AppRoutes.authSuccess,
        builder: (context, state) => const AuthSuccessPage(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.addAddress,
        builder: (context, state) => const AddAddressPage(),
      ),
      GoRoute(
        path: AppRoutes.savedAddresses,
        builder: (context, state) => const SavedAddressesPage(),
      ),
      GoRoute(
        path: AppRoutes.restaurants,
        builder: (context, state) => const RestaurantsPage(),
      ),
      GoRoute(
        path: AppRoutes.restaurantDetails,
        builder: (_, state) {
          final id = state.pathParameters['id']!;
          return RestaurantDetailsPage(restaurantId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.restaurantProduct,
        builder: (_, state) {
          final restaurantId = state.pathParameters['id']!;
          final productId = state.pathParameters['productId']!;
          return RestaurantProductPage(
            restaurantId: restaurantId,
            productId: productId,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.supermarket,
        builder: (context, state) => const SupermarketPage(),
      ),
      GoRoute(
        path: AppRoutes.supermarketProducts,
        builder: (_, state) {
          final id = state.pathParameters['id']!;
          return SupermarketProductsPage(storeId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.supermarketProduct,
        builder: (_, state) {
          final productId = state.pathParameters['productId']!;
          return SupermarketProductPage(productId: productId);
        },
      ),
      GoRoute(
        path: AppRoutes.beauty,
        builder: (context, state) => const BeautyPage(),
      ),
      GoRoute(
        path: AppRoutes.beautyProducts,
        builder: (_, state) {
          final id = state.pathParameters['id']!;
          return BeautyProductsPage(storeId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.beautyProduct,
        builder: (_, state) {
          final productId = state.pathParameters['productId']!;
          return BeautyProductPage(productId: productId);
        },
      ),
      GoRoute(
        path: AppRoutes.marketplace,
        builder: (context, state) => const MarketplacePage(),
      ),
      GoRoute(
        path: AppRoutes.marketplaceProduct,
        builder: (_, state) {
          final productId = state.pathParameters['productId']!;
          return MarketplaceProductPage(productId: productId);
        },
      ),
      GoRoute(
        path: AppRoutes.addProduct,
        builder: (context, state) => const AddProductPage(),
      ),
      GoRoute(
        path: AppRoutes.marketplaceCamera,
        builder: (context, state) => const MarketplaceCameraPage(),
      ),
      GoRoute(
        path: AppRoutes.cart,
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: AppRoutes.orderType,
        builder: (context, state) => const OrderTypePage(),
      ),
      GoRoute(
        path: AppRoutes.checkout,
        builder: (_, state) {
          final orderType = state.uri.queryParameters['type'] ?? 'delivery';
          return CheckoutPage(orderType: orderType);
        },
      ),
      GoRoute(
        path: AppRoutes.orders,
        builder: (context, state) => const OrdersPage(),
      ),
      GoRoute(
        path: AppRoutes.orderDetails,
        builder: (_, state) {
          final id = state.pathParameters['id']!;
          return OrderDetailsPage(orderId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.customerReviews,
        builder: (_, state) {
          final id = state.pathParameters['id']!;
          return CustomerReviewsPage(targetId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.favorites,
        builder: (context, state) => const FavoritesPage(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfilePage(),
      ),
    ],
    errorBuilder: (_, state) => Scaffold(
      body: Center(
        child: Text('Route not found: ${state.uri}'),
      ),
    ),
  );
});
