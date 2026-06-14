import 'package:flutter/material.dart';

import '../../../../core/widgets/feature_placeholder_page.dart';

class SupermarketProductsPage extends StatelessWidget {
  const SupermarketProductsPage({super.key, required this.storeId});

  final String storeId;

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'منتجات السوبر ماركت',
      subtitle: 'Store: $storeId',
    );
  }
}
