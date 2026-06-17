import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/neama_api_repository.dart';
import '../../../../core/models/api_models.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_button.dart';
import '../widgets/cart_item_tile.dart';
import '../../data/cart_mock_data.dart';

class CartPage extends ConsumerStatefulWidget {
  const CartPage({super.key});

  @override
  ConsumerState<CartPage> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  int _navIndex = 1;

  void _onNavTap(int index) {
    setState(() => _navIndex = index);
    switch (index) {
      case 0:
        context.go(AppRoutes.home);
      case 1:
        break;
      case 2:
        context.push(AppRoutes.orders);
      case 3:
        context.push(AppRoutes.profile);
    }
  }

  Future<void> _updateQuantity(BasketItemModel item, int quantity) async {
    try {
      final basket = await ref.read(basketProvider.future);
      final items = List<BasketItemModel>.from(basket.items);
      final index = items.indexWhere((entry) => entry.id == item.id);

      if (index == -1) return;

      if (quantity <= 0) {
        items.removeAt(index);
      } else {
        final current = items[index];
        items[index] = BasketItemModel(
          id: current.id,
          productName: current.productName,
          price: current.price,
          quantity: quantity,
          branchId: current.branchId,
          pictureUrl: current.pictureUrl,
        );
      }

      await ref.read(neamaApiRepositoryProvider).updateBasket(items);
      ref.invalidate(basketProvider);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(apiErrorMessage(error))),
      );
    }
  }

  CartItem _toCartItem(BasketItemModel item) {
    return CartItem(
      id: item.id.toString(),
      name: item.productName,
      storeName: 'فرع #${item.branchId}',
      price: item.price,
      imageAsset: item.pictureUrl ?? '',
      quantity: item.quantity,
    );
  }

  @override
  Widget build(BuildContext context) {
    final basketAsync = ref.watch(basketProvider);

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
                      'السلة',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading24.copyWith(fontSize: 22),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: basketAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: Text(apiErrorMessage(error)),
                ),
                data: (basket) {
                  if (basket.items.isEmpty) {
                    return _EmptyCart(
                      onBrowse: () => context.go(AppRoutes.home),
                    );
                  }

                  final subtotal = basket.subtotal;
                  final delivery = basket.shippingPrice > 0
                      ? basket.shippingPrice
                      : deliveryFee;
                  final total =
                      basket.total > 0 ? basket.total : subtotal + delivery;

                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    itemCount: basket.items.length + 1,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      if (index == basket.items.length) {
                        return _CartSummary(
                          subtotal: subtotal,
                          deliveryFee: delivery,
                          total: total,
                        );
                      }

                      final item = basket.items[index];
                      final cartItem = _toCartItem(item);
                      return CartItemTile(
                        item: cartItem,
                        onIncrement: () =>
                            _updateQuantity(item, item.quantity + 1),
                        onDecrement: () =>
                            _updateQuantity(item, item.quantity - 1),
                        onRemove: () => _updateQuantity(item, 0),
                      );
                    },
                  );
                },
              ),
            ),
            basketAsync.maybeWhen(
              data: (basket) {
                if (basket.items.isEmpty) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: AppButton(
                    label: 'إتمام الطلب',
                    onPressed: () => context.push(AppRoutes.orderType),
                  ),
                );
              },
              orElse: () => const SizedBox.shrink(),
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

class _EmptyCart extends StatelessWidget {
  const _EmptyCart({required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 80,
              color: AppColors.primary.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 20),
            Text('سلتك فارغة', style: AppTextStyles.heading20),
            const SizedBox(height: 8),
            Text(
              'ابدأ بإضافة منتجات من المتاجر المفضلة لديك',
              style: AppTextStyles.body16Secondary,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            AppButton(label: 'تصفح المتاجر', onPressed: onBrowse),
          ],
        ),
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  const _CartSummary({
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
  });

  final double subtotal;
  final double deliveryFee;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _SummaryRow(
            label: 'المجموع الفرعي',
            value: '${subtotal.toStringAsFixed(0)} جنيه',
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'رسوم التوصيل',
            value: '${deliveryFee.toStringAsFixed(0)} جنيه',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          _SummaryRow(
            label: 'الإجمالي',
            value: '${total.toStringAsFixed(0)} جنيه',
            isTotal: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final style = isTotal
        ? AppTextStyles.body16.copyWith(fontWeight: FontWeight.w700)
        : AppTextStyles.body16Secondary;
    final valueStyle = isTotal
        ? AppTextStyles.body16Primary.copyWith(fontWeight: FontWeight.w700)
        : AppTextStyles.body16;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(value, style: valueStyle),
        Text(label, style: style),
      ],
    );
  }
}
