import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/models/store_item.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/product_grid_card.dart';
import '../../../home/presentation/widgets/home_search_bar.dart';

class MarketplacePage extends ConsumerStatefulWidget {
  const MarketplacePage({super.key});

  @override
  ConsumerState<MarketplacePage> createState() => _MarketplacePageState();
}

class _MarketplacePageState extends ConsumerState<MarketplacePage> {
  int _navIndex = 0;
  String _search = '';

  void _onNavTap(int index) {
    setState(() => _navIndex = index);
    switch (index) {
      case 0:
        context.go(AppRoutes.home);
      case 1:
        context.push(AppRoutes.cart);
      case 2:
        context.push(AppRoutes.orders);
      case 3:
        context.push(AppRoutes.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync =
        ref.watch(marketplaceProductsProvider(_search.isEmpty ? null : _search));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 16, 0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                  ),
                  Expanded(
                    child: Text(
                      'سوق المستخدمين',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading24.copyWith(fontSize: 22),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: HomeSearchBar(
                onChanged: (value) => setState(() => _search = value.trim()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppButton(
                label: 'أضف منتجك للبيع',
                onPressed: () => context.push(AppRoutes.addProduct),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: productsAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(child: Text(apiErrorMessage(error))),
                data: (result) {
                  final products = result.items;
                  if (products.isEmpty) {
                    return Center(
                      child: Text(
                        'لا توجد منتجات حالياً',
                        style: AppTextStyles.body16Secondary,
                      ),
                    );
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.68,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductGridCard(
                        product: CatalogProduct(
                          id: product.id.toString(),
                          name: product.name,
                          price: product.priceLabel,
                          oldPrice: '',
                          imageAsset: product.primaryImage ?? '',
                          rating: 4.5,
                          location: product.locationLabel,
                        ),
                        showLocation: true,
                        onTap: () => context.push(
                          AppRoutes.marketplaceProduct.replaceFirst(
                            ':productId',
                            product.id.toString(),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            AppBottomNavBar(
              currentIndex: _navIndex,
              onTap: _onNavTap,
            ),
          ],
        ),
      ),
    );
  }
}
