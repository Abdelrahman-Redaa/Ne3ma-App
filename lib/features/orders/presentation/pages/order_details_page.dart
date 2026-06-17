import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/models/api_models.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../widgets/order_card.dart';

class OrderDetailsPage extends ConsumerWidget {
  const OrderDetailsPage({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderAsync = ref.watch(orderProvider(int.tryParse(orderId) ?? 0));

    return orderAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(leading: const BackButton()),
        body: Center(child: Text(apiErrorMessage(error))),
      ),
      data: (order) => Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          leading: const BackButton(),
          title: Text('تفاصيل الطلب', style: AppTextStyles.heading20),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(order.storeName ?? 'طلب', style: AppTextStyles.heading20),
                        const SizedBox(height: 4),
                        Text(order.orderNumber, style: AppTextStyles.body16Muted),
                        const SizedBox(height: 8),
                        OrderStatusBadge(status: order.status),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AppMediaImage(
                      imageUrl: order.imageUrl,
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      fallback: Container(
                        width: 72,
                        height: 72,
                        color: AppColors.primary.withValues(alpha: 0.1),
                        child: const Icon(
                          Icons.storefront_outlined,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _InfoCard(
              title: 'المنتجات',
              child: Column(
                children: order.items.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${(item.price * item.quantity).toStringAsFixed(0)} جنيه',
                          style: AppTextStyles.body16Primary.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            '${item.productName} × ${item.quantity}',
                            textAlign: TextAlign.right,
                            style: AppTextStyles.body16,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),
            _InfoCard(
              title: 'تفاصيل التوصيل',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (order.address != null)
                    _DetailRow(
                      icon: Icons.location_on_outlined,
                      text: order.address!,
                    ),
                  if (order.date != null) ...[
                    const SizedBox(height: 8),
                    _DetailRow(icon: Icons.access_time, text: order.date!),
                  ],
                  if (order.paymentMethod != null) ...[
                    const SizedBox(height: 8),
                    _DetailRow(
                      icon: Icons.payment_outlined,
                      text: order.paymentMethod!,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    order.totalLabel,
                    style: AppTextStyles.body16Primary.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    'الإجمالي',
                    style: AppTextStyles.body16.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, textAlign: TextAlign.right, style: AppTextStyles.heading20),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.right,
            style: AppTextStyles.body16Secondary,
          ),
        ),
        const SizedBox(width: 8),
        Icon(icon, size: 20, color: AppColors.primary),
      ],
    );
  }
}
