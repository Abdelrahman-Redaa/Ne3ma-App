import 'package:flutter/material.dart';

import '../models/store_item.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/json_parser.dart';
import 'app_network_image.dart';
import 'app_button.dart';

class CatalogProductDetailPage extends StatelessWidget {
  const CatalogProductDetailPage({
    super.key,
    required this.product,
    this.location,
    this.fallbackIcon = Icons.shopping_bag_outlined,
  });

  final StoreProductItem product;
  final String? location;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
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
                        imageUrl: isNetworkUrl(product.imageAsset)
                            ? product.imageAsset
                            : null,
                        assetPath: isNetworkUrl(product.imageAsset)
                            ? null
                            : product.imageAsset,
                        height: 240,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        fallback: Container(
                          height: 240,
                          color: AppColors.primary.withValues(alpha: 0.12),
                          child: Icon(
                            fallbackIcon,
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
                    if (location != null) ...[
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            location!,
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
                    if (product.unitLabel != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        product.unitLabel!,
                        style: AppTextStyles.body16Muted,
                        textAlign: TextAlign.right,
                      ),
                    ],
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
              child: AppButton(
                label: 'أضف إلى السلة',
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
