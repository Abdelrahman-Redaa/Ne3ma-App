import 'package:flutter/material.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/api_branch_products_page.dart';
import '../../../../core/widgets/filter_chips_row.dart';

class RestaurantDetailsPage extends StatelessWidget {
  const RestaurantDetailsPage({super.key, required this.restaurantId});

  final String restaurantId;

  static const _filters = [
    FilterChipItem(id: 'all', label: 'الكل'),
    FilterChipItem(id: 'offers', label: 'عروض'),
    FilterChipItem(id: 'lowest_price', label: 'الأقل سعراً'),
    FilterChipItem(id: 'top_rated', label: 'الأعلى تقييماً'),
  ];

  @override
  Widget build(BuildContext context) {
    return ApiBranchProductsPage(
      branchId: int.tryParse(restaurantId) ?? 0,
      filters: _filters,
      routeBuilder: (productId) => AppRoutes.restaurantProduct
          .replaceFirst(':id', restaurantId)
          .replaceFirst(':productId', productId),
      fallbackIcon: Icons.restaurant_outlined,
    );
  }
}
