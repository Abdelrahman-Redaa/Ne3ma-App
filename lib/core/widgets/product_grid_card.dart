import 'package:flutter/material.dart';

import '../models/store_item.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_asset_image.dart';
import 'app_network_image.dart';
import '../utils/json_parser.dart';

class ProductGridCard extends StatelessWidget {
  const ProductGridCard({
    super.key,
    required this.product,
    required this.onTap,
    this.showLocation = false,
  });

  final CatalogProduct product;
  final VoidCallback onTap;
  final bool showLocation;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: AppMediaImage(
                imageUrl: isNetworkUrl(product.imageAsset) ? product.imageAsset : null,
                assetPath: isNetworkUrl(product.imageAsset) ? null : product.imageAsset,
                height: 116,
                width: double.infinity,
                fit: BoxFit.cover,
                fallback: Container(
                  height: 116,
                  color: AppColors.primary.withValues(alpha: 0.1),
                  child: const Icon(
                    Icons.image_outlined,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    product.name,
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body16.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  if (!showLocation) ...[
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          product.rating.toStringAsFixed(1),
                          style: AppTextStyles.body16Secondary.copyWith(
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.star,
                          size: 14,
                          color: Color(0xFFFFB800),
                        ),
                      ],
                    ),
                  ],
                  if (product.unitLabel != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      product.unitLabel!,
                      textAlign: TextAlign.right,
                      style: AppTextStyles.body16Muted.copyWith(fontSize: 11),
                    ),
                  ],
                  if (showLocation && product.location != null) ...[
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Flexible(
                          child: Text(
                            product.location!,
                            textAlign: TextAlign.right,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.body16Muted.copyWith(fontSize: 11),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        product.price,
                        style: AppTextStyles.body16Primary.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      if (product.oldPrice.isNotEmpty) ...[
                        const SizedBox(width: 6),
                        Text(
                          product.oldPrice,
                          style: AppTextStyles.body16Muted.copyWith(
                            decoration: TextDecoration.lineThrough,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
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
