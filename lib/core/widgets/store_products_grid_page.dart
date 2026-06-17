import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/store_item.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_asset_image.dart';
import '../widgets/app_network_image.dart';
import '../utils/json_parser.dart';
import '../widgets/filter_chips_row.dart';
import '../widgets/product_grid_card.dart';

class StoreProductsGridPage extends StatefulWidget {
  const StoreProductsGridPage({
    super.key,
    required this.store,
    required this.products,
    required this.filters,
    required this.onProductTap,
    this.fallbackIcon = Icons.storefront_outlined,
  });

  final StoreItem store;
  final List<StoreProductItem> products;
  final List<FilterChipItem> filters;
  final ValueChanged<StoreProductItem> onProductTap;
  final IconData fallbackIcon;

  @override
  State<StoreProductsGridPage> createState() => _StoreProductsGridPageState();
}

class _StoreProductsGridPageState extends State<StoreProductsGridPage> {
  late String _selectedFilter;

  @override
  void initState() {
    super.initState();
    _selectedFilter = widget.filters.first.id;
  }

  List<StoreProductItem> get _filteredProducts {
    final filter = _selectedFilter;

    if (filter == 'all' || filter == 'best_selling') {
      return widget.products;
    }

    if (filter == 'offers') {
      return widget.products
          .where((product) => product.oldPrice.isNotEmpty)
          .toList();
    }

    if (filter == 'lowest_price') {
      final items = List<StoreProductItem>.from(widget.products);
      items.sort(
        (a, b) => _parsePrice(a.price).compareTo(_parsePrice(b.price)),
      );
      return items;
    }

    if (filter == 'top_rated') {
      final items = List<StoreProductItem>.from(widget.products);
      items.sort((a, b) => b.rating.compareTo(a.rating));
      return items;
    }

    return widget.products
        .where((product) => product.category == filter)
        .toList();
  }

  double _parsePrice(String price) {
    final digits = price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(digits) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: AppMediaImage(
                imageUrl: isNetworkUrl(widget.store.coverAsset)
                    ? widget.store.coverAsset
                    : null,
                assetPath: isNetworkUrl(widget.store.coverAsset)
                    ? null
                    : widget.store.coverAsset,
                fit: BoxFit.cover,
                width: double.infinity,
                fallback: Container(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  child: Icon(
                    widget.fallbackIcon,
                    size: 72,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.store.name,
                    textAlign: TextAlign.right,
                    style: AppTextStyles.heading24,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        widget.store.distance,
                        style: AppTextStyles.body16Secondary,
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.location_on_outlined,
                        size: 20,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FilterChipsRow(
                items: widget.filters,
                selectedId: _selectedFilter,
                onSelected: (id) => setState(() => _selectedFilter = id),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = products[index];
                  return ProductGridCard(
                    product: product.toCatalogProduct(),
                    onTap: () => widget.onProductTap(product),
                  );
                },
                childCount: products.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
