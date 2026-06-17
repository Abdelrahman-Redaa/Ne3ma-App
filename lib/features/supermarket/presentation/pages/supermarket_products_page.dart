import 'package:flutter/material.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/api_branch_products_page.dart';
import '../../../../core/widgets/filter_chips_row.dart';

class SupermarketProductsPage extends StatelessWidget {
  const SupermarketProductsPage({super.key, required this.storeId});

  final String storeId;

  static const _filters = [
    FilterChipItem(id: 'all', label: 'الكل'),
    FilterChipItem(id: 'offers', label: 'عروض'),
    FilterChipItem(id: 'lowest_price', label: 'الأقل سعراً'),
    FilterChipItem(id: 'top_rated', label: 'الأعلى تقييماً'),
  ];

  @override
  Widget build(BuildContext context) {
    return ApiBranchProductsPage(
      branchId: int.tryParse(storeId) ?? 0,
      filters: _filters,
      routeBuilder: (productId) =>
          AppRoutes.supermarketProduct.replaceFirst(':productId', productId),
      fallbackIcon: Icons.shopping_cart_outlined,
    );
  }
}
