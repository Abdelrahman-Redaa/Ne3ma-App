import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../network/api_exception.dart';
import '../data/neama_api_repository.dart';
import '../providers/api_providers.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/catalog_mappers.dart';
import '../widgets/app_network_image.dart';
import '../widgets/filter_chips_row.dart';
import '../widgets/store_products_grid_page.dart';

class ApiBranchProductsPage extends ConsumerWidget {
  const ApiBranchProductsPage({
    super.key,
    required this.branchId,
    required this.filters,
    required this.routeBuilder,
    this.fallbackIcon = Icons.storefront_outlined,
  });

  final int branchId;
  final List<FilterChipItem> filters;
  final String Function(String productId) routeBuilder;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchAsync = ref.watch(branchProvider(branchId));
    final itemsAsync = ref.watch(branchItemsProvider(branchId));

    return branchAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(leading: const BackButton()),
        body: Center(child: Text(apiErrorMessage(error))),
      ),
      data: (branch) {
        final store = CatalogMappers.branchToStoreItem(branch);

        return itemsAsync.when(
          loading: () => StoreProductsGridPage(
            store: store,
            products: const [],
            filters: filters,
            fallbackIcon: fallbackIcon,
            onProductTap: (_) {},
          ),
          error: (error, _) => Scaffold(
            appBar: AppBar(leading: const BackButton()),
            body: Center(child: Text(apiErrorMessage(error))),
          ),
          data: (items) {
            final products =
                items.map(CatalogMappers.itemToStoreProduct).toList();

            return StoreProductsGridPage(
              store: store,
              products: products,
              filters: filters,
              fallbackIcon: fallbackIcon,
              onProductTap: (product) =>
                  context.push(routeBuilder(product.id)),
            );
          },
        );
      },
    );
  }
}

class ApiProductDetailPage extends ConsumerStatefulWidget {
  const ApiProductDetailPage({
    super.key,
    required this.productId,
    this.fallbackIcon = Icons.shopping_bag_outlined,
  });

  final int productId;
  final IconData fallbackIcon;

  @override
  ConsumerState<ApiProductDetailPage> createState() => _ApiProductDetailPageState();
}

class _ApiProductDetailPageState extends ConsumerState<ApiProductDetailPage> {
  bool _isAdding = false;

  Future<void> _addToCart() async {
    setState(() => _isAdding = true);
    try {
      final item =
          await ref.read(itemProvider(widget.productId).future);
      await ref.read(neamaApiRepositoryProvider).addItemToBasket(item);
      ref.invalidate(basketProvider);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تمت الإضافة إلى السلة')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(apiErrorMessage(error))),
      );
    } finally {
      if (mounted) setState(() => _isAdding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final itemAsync = ref.watch(itemProvider(widget.productId));

    return itemAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(leading: const BackButton()),
        body: Center(child: Text(apiErrorMessage(error))),
      ),
      data: (item) {
        final product = CatalogMappers.itemToStoreProduct(item);

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            elevation: 0,
            leading: const BackButton(),
            title: Text('تفاصيل المنتج', style: AppTextStyles.heading20),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: AppMediaImage(
                            imageUrl: item.imageUrl,
                            height: 240,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            fallback: Container(
                              height: 240,
                              color: AppColors.primary.withValues(alpha: 0.12),
                              child: Icon(
                                widget.fallbackIcon,
                                size: 90,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          product.name,
                          style: AppTextStyles.heading24,
                          textAlign: TextAlign.right,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              product.price,
                              style: AppTextStyles.body16Primary.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                              ),
                            ),
                            if (product.oldPrice.isNotEmpty) ...[
                              const SizedBox(width: 8),
                              Text(
                                product.oldPrice,
                                style: AppTextStyles.body16Muted.copyWith(
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 22),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.cardBackground,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'وصف المنتج',
                                style: AppTextStyles.heading20,
                                textAlign: TextAlign.right,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                product.description ?? 'لا يوجد وصف متاح حالياً.',
                                style: AppTextStyles.body16Secondary,
                                textAlign: TextAlign.right,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: _isAdding ? null : _addToCart,
                      child: _isAdding
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text('أضف إلى السلة', style: AppTextStyles.button20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
