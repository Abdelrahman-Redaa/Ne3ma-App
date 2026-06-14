import 'package:flutter/material.dart';

import '../../../../core/widgets/feature_placeholder_page.dart';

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
    return FeaturePlaceholderPage(
      title: 'تفاصيل المنتج',
      subtitle: 'Restaurant: $restaurantId | Product: $productId',
    );
  }
}
