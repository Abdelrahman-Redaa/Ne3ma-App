import 'package:flutter/material.dart';

import '../../../../core/widgets/feature_placeholder_page.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'عرض التفاصيل',
      subtitle: 'Order: $orderId',
    );
  }
}
