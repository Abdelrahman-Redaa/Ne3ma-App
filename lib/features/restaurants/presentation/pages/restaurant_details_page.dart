import 'package:flutter/material.dart';

import '../../../../core/widgets/feature_placeholder_page.dart';

class RestaurantDetailsPage extends StatelessWidget {
  const RestaurantDetailsPage({super.key, required this.restaurantId});

  final String restaurantId;

  @override
  Widget build(BuildContext context) {
    return FeaturePlaceholderPage(
      title: 'تفاصيل المطعم',
      subtitle: 'ID: $restaurantId',
    );
  }
}
