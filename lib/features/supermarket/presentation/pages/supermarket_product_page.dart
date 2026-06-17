import 'package:flutter/material.dart';

import '../../../../core/widgets/api_branch_products_page.dart';

class SupermarketProductPage extends StatelessWidget {
  const SupermarketProductPage({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return ApiProductDetailPage(
      productId: int.tryParse(productId) ?? 0,
      fallbackIcon: Icons.shopping_basket_outlined,
    );
  }
}
