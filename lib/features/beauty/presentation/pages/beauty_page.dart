import 'package:flutter/material.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/widgets/api_catalog_list_page.dart';

class BeautyPage extends StatelessWidget {
  const BeautyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ApiCatalogListPage(
      title: 'عناية وجمال',
      categoryKey: 'beauty',
      detailsRoute: AppRoutes.beautyProducts,
      fallbackIcon: Icons.spa_outlined,
    );
  }
}
