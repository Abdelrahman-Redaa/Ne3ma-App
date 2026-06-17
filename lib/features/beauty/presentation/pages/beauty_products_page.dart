import 'package:flutter/material.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/api_branch_products_page.dart';
import '../../../../core/widgets/filter_chips_row.dart';

class BeautyProductsPage extends StatelessWidget {
  const BeautyProductsPage({super.key, required this.storeId});

  final String storeId;

  static const _filters = [
    FilterChipItem(id: 'all', label: 'الكل'),
    FilterChipItem(id: 'مكياج', label: 'مكياج'),
    FilterChipItem(id: 'عطور', label: 'عطور'),
    FilterChipItem(id: 'شعر', label: 'شعر'),
    FilterChipItem(id: 'بشرة', label: 'بشرة'),
    FilterChipItem(id: 'best_selling', label: 'الأكثر مبيعاً'),
  ];

  @override
  Widget build(BuildContext context) {
    return ApiBranchProductsPage(
      branchId: int.tryParse(storeId) ?? 0,
      filters: _filters,
      routeBuilder: (productId) =>
          AppRoutes.beautyProduct.replaceFirst(':productId', productId),
      fallbackIcon: Icons.spa_outlined,
    );
  }
}
