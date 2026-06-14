import 'package:flutter/material.dart';

import '../../../../core/widgets/feature_placeholder_page.dart';

class BeautyProductsPage extends StatelessWidget {
  const BeautyProductsPage({super.key, required this.storeId});

  final String storeId;

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'منتجات العناية',
      subtitle: 'Store: $storeId',
    );
  }
}
