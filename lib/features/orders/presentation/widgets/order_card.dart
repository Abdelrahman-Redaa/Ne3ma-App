import 'package:flutter/material.dart';

import '../../../../core/models/api_models.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_network_image.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
    required this.onTap,
  });

  final OrderApiModel order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const Icon(
                Icons.chevron_left,
                color: AppColors.textMuted,
                size: 22,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      order.storeName ?? 'طلب',
                      style: AppTextStyles.body16.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      order.orderNumber,
                      style: AppTextStyles.body16Muted.copyWith(fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      order.date ?? '',
                      style: AppTextStyles.body16Secondary.copyWith(fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          order.totalLabel,
                          style: AppTextStyles.body16Primary.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 10),
                        OrderStatusBadge(status: order.status),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AppMediaImage(
                  imageUrl: order.imageUrl,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  fallback: Container(
                    width: 64,
                    height: 64,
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
      ),
    );
  }
}

class OrderStatusBadge extends StatelessWidget {
  const OrderStatusBadge({super.key, required this.status});

  final int status;

  Color get _color {
    return switch (status) {
      0 => const Color(0xFFFFB800),
      3 => const Color(0xFFFFB800),
      4 => AppColors.primary,
      5 => const Color(0xFF4CAF50),
      _ => AppColors.error,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        orderStatusLabel(status),
        style: AppTextStyles.body16.copyWith(
          fontSize: 12,
          color: _color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
