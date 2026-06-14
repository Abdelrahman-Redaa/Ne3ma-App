import 'package:flutter/material.dart';

import '../../../../core/widgets/feature_placeholder_page.dart';

class SupermarketProductPage extends StatelessWidget {
  const SupermarketProductPage({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'تفاصيل المنتج',
      subtitle: 'Product: $productId',
    );
  }
}
