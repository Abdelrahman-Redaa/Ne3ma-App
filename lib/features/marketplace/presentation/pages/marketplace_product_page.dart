import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/models/store_item.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/widgets/catalog_product_detail_page.dart';

class MarketplaceProductPage extends ConsumerWidget {
  const MarketplaceProductPage({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsync =
        ref.watch(marketplaceProductProvider(int.tryParse(productId) ?? 0));

    return productAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(leading: const BackButton()),
        body: Center(child: Text(apiErrorMessage(error))),
      ),
      data: (product) {
        final item = StoreProductItem(
          id: product.id.toString(),
          name: product.name,
          price: product.priceLabel,
          oldPrice: '',
          imageAsset: product.primaryImage ?? '',
          rating: 4.5,
          description: product.description,
        );

        return CatalogProductDetailPage(
          product: item,
          location: product.locationLabel,
          fallbackIcon: Icons.storefront_outlined,
        );
      },
    );
  }
}
