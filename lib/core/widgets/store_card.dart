import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_asset_image.dart';
import 'app_network_image.dart';
import '../utils/json_parser.dart';

class StoreCard extends StatelessWidget {
  const StoreCard({
    super.key,
    required this.name,
    required this.distance,
    required this.hours,
    required this.imageAsset,
    required this.onTap,
    this.fallbackIcon = Icons.storefront_outlined,
  });

  final String name;
  final String distance;
  final String hours;
  final String imageAsset;
  final VoidCallback onTap;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: AppMediaImage(
                imageUrl: isNetworkUrl(imageAsset) ? imageAsset : null,
                assetPath: isNetworkUrl(imageAsset) ? null : imageAsset,
                height: 165,
                width: double.infinity,
                fit: BoxFit.cover,
                fallback: Container(
                  height: 165,
                  color: AppColors.primary.withValues(alpha: 0.12),
                  child: Icon(
                    fallbackIcon,
                    size: 48,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    name,
                    textAlign: TextAlign.right,
                    style: AppTextStyles.body16.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        distance,
                        style: AppTextStyles.body16Secondary.copyWith(fontSize: 14),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.location_on_outlined,
                        size: 20,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        hours,
                        style: AppTextStyles.body16Secondary.copyWith(fontSize: 14),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.access_time,
                        size: 20,
                        color: AppColors.primary,
                      ),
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
