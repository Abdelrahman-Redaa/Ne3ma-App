import 'package:flutter/material.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/api_catalog_list_page.dart';

class SupermarketPage extends StatelessWidget {
  const SupermarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ApiCatalogListPage(
      title: 'سوبر ماركت',
      categoryKey: 'supermarket',
      detailsRoute: AppRoutes.supermarketProducts,
      fallbackIcon: Icons.shopping_cart_outlined,
    );
  }
}
