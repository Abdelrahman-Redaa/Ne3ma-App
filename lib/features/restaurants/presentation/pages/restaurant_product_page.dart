import 'package:flutter/material.dart';

import '../../../../core/widgets/api_branch_products_page.dart';

class RestaurantProductPage extends StatelessWidget {
  const RestaurantProductPage({
    super.key,
    required this.restaurantId,
    required this.productId,
  });

  final String restaurantId;
  final String productId;

  @override
  Widget build(BuildContext context) {
    return ApiProductDetailPage(
      productId: int.tryParse(productId) ?? 0,
      fallbackIcon: Icons.fastfood_outlined,
    );
  }
}
