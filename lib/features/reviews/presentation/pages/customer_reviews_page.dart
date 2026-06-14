import 'package:flutter/material.dart';

import '../../../../core/widgets/feature_placeholder_page.dart';

class CustomerReviewsPage extends StatelessWidget {
  const CustomerReviewsPage({super.key, required this.targetId});

  final String targetId;

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'تقييم العملاء',
      subtitle: 'Target: $targetId',
    );
  }
}
