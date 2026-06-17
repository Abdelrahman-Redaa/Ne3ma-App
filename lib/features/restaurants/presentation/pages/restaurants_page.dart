import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/api_catalog_list_page.dart';

class RestaurantsPage extends StatelessWidget {
  const RestaurantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ApiCatalogListPage(
      title: 'المطاعم',
      categoryKey: 'restaurants',
      detailsRoute: AppRoutes.restaurantDetails,
      fallbackIcon: Icons.restaurant_outlined,
    );
  }
}
