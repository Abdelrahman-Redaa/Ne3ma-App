import 'package:flutter/material.dart';

import '../../../../core/constants/profile_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/json_parser.dart';
import '../../../../core/widgets/app_asset_image.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../data/profile_mock_data.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.user});

  final ProfileUser user;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          ClipOval(
            child: AppMediaImage(
              imageUrl: isNetworkUrl(user.avatarAsset) ? user.avatarAsset : null,
              assetPath: isNetworkUrl(user.avatarAsset)
                  ? null
                  : (user.avatarAsset ?? ProfileAssets.avatar),
              width: 88,
              height: 88,
              fit: BoxFit.cover,
              fallback: Container(
                width: 88,
                height: 88,
                color: AppColors.primary.withValues(alpha: 0.12),
                child: const Icon(
                  Icons.person,
                  size: 48,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            user.name,
            style: AppTextStyles.heading20,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            user.phone,
            style: AppTextStyles.body16Secondary,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            user.email,
            style: AppTextStyles.body16Muted.copyWith(fontSize: 13),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _StatChip(
                  value: '${user.ordersCount}',
                  label: 'طلبات',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatChip(
                  value: '${user.favoritesCount}',
                  label: 'مفضلة',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatChip(
                  value: '${user.addressesCount}',
                  label: 'عناوين',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: AppTextStyles.body16Primary.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTextStyles.body16Secondary.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
