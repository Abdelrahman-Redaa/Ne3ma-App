import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/filter_chips_row.dart';
import '../widgets/order_card.dart';

class OrdersPage extends ConsumerStatefulWidget {
  const OrdersPage({super.key});

  @override
  ConsumerState<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends ConsumerState<OrdersPage> {
  String _selectedFilter = 'all';
  int _navIndex = 2;

  static const _filters = [
    FilterChipItem(id: 'all', label: 'الكل'),
    FilterChipItem(id: '3', label: 'قيد التحضير'),
    FilterChipItem(id: '4', label: 'في الطريق'),
    FilterChipItem(id: '5', label: 'تم التوصيل'),
  ];

  void _onNavTap(int index) {
    setState(() => _navIndex = index);
    switch (index) {
      case 0:
        context.go(AppRoutes.home);
      case 1:
        context.push(AppRoutes.cart);
      case 2:
        break;
      case 3:
        context.push(AppRoutes.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ordersAsync = ref.watch(ordersProvider);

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
                      'الطلبات',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading24.copyWith(fontSize: 22),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: FilterChipsRow(
                items: _filters,
                selectedId: _selectedFilter,
                onSelected: (id) => setState(() => _selectedFilter = id),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ordersAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(child: Text(apiErrorMessage(error))),
                data: (orders) {
                  final filtered = _selectedFilter == 'all'
                      ? orders
                      : orders
                          .where(
                            (order) =>
                                order.status.toString() == _selectedFilter,
                          )
                          .toList();

                  if (filtered.isEmpty) {
                    return Center(
                      child: Text(
                        'لا توجد طلبات في هذا القسم',
                        style: AppTextStyles.body16Secondary,
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(ordersProvider);
                      await ref.read(ordersProvider.future);
                    },
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      itemCount: filtered.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final order = filtered[index];
                        return OrderCard(
                          order: order,
                          onTap: () => context.push(
                            AppRoutes.orderDetails
                                .replaceFirst(':id', order.id.toString()),
                          ),
                        );
                      },
                    ),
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
