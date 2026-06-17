import 'package:flutter/material.dart';

import '../../../../core/widgets/api_branch_products_page.dart';

class BeautyProductPage extends StatelessWidget {
  const BeautyProductPage({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return ApiProductDetailPage(
      productId: int.tryParse(productId) ?? 0,
      fallbackIcon: Icons.spa_outlined,
    );
  }
}
