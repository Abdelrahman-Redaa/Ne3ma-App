import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../data/profile_mock_data.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_tile.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  int _navIndex = 3;

  void _onNavTap(int index) {
    setState(() => _navIndex = index);
    switch (index) {
      case 0:
        context.go(AppRoutes.home);
      case 1:
        context.push(AppRoutes.cart);
      case 2:
        context.push(AppRoutes.orders);
      case 3:
        break;
    }
  }

  void _onMenuTap(ProfileMenuItem item) {
    switch (item.id) {
      case 'addresses':
        context.push(AppRoutes.savedAddresses);
      case 'favorites':
        context.push(AppRoutes.favorites);
      case 'notifications':
        _showInfoSheet(
          title: 'الإشعارات',
          body: 'يمكنك تفعيل إشعارات الطلبات والعروض من إعدادات الجهاز.',
        );
      case 'payment':
        _showInfoSheet(
          title: 'طرق الدفع',
          body: 'الدفع عند الاستلام متاح حالياً. طرق الدفع الإلكتروني قريباً.',
        );
      case 'stats':
        _showStatsSheet();
      case 'privacy':
        _showInfoSheet(
          title: 'الخصوصية والأمان',
          body: 'بياناتك محمية ولا تُشارك مع أطراف ثالثة دون موافقتك.',
        );
      case 'support':
        _showInfoSheet(
          title: 'الدعم والمساعدة',
          body: 'للتواصل: support@ne3ma.com أو 19999',
        );
    }
  }

  void _showInfoSheet({required String title, required String body}) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, textAlign: TextAlign.right, style: AppTextStyles.heading20),
              const SizedBox(height: 12),
              Text(body, textAlign: TextAlign.right, style: AppTextStyles.body16Secondary),
            ],
          ),
        );
      },
    );
  }

  void _showStatsSheet() {
    final statsAsync = ref.read(impactStatsProvider);

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          child: statsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, _) => Text(apiErrorMessage(error)),
            data: (stats) => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('إحصائياتك', textAlign: TextAlign.right, style: AppTextStyles.heading20),
                const SizedBox(height: 16),
                _StatsRow(label: 'إجمالي الطلبات', value: '${stats.ordersCount}'),
                _StatsRow(label: 'الأماكن المفضلة', value: '${stats.favoritesCount}'),
                _StatsRow(label: 'العناوين المحفوظة', value: '${stats.addressesCount}'),
                if (stats.savedFoodKg > 0)
                  _StatsRow(
                    label: 'طعام تم إنقاذه',
                    value: '${stats.savedFoodKg.toStringAsFixed(1)} كجم',
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تسجيل الخروج', style: AppTextStyles.heading20),
        content: Text(
          'هل أنت متأكد من تسجيل الخروج؟',
          style: AppTextStyles.body16Secondary,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              'تسجيل الخروج',
              style: AppTextStyles.body16Primary.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await ref.read(authControllerProvider.notifier).logout();
      if (!mounted) return;
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(profileInfoProvider);
    final statsAsync = ref.watch(impactStatsProvider);

    final user = profileAsync.maybeWhen(
      data: (profile) => ProfileUser(
        name: profile.name,
        phone: profile.phone ?? '',
        email: profile.email,
        avatarAsset: profile.avatarUrl,
        ordersCount: statsAsync.maybeWhen(
          data: (stats) => stats.ordersCount,
          orElse: () => mockProfileUser.ordersCount,
        ),
        favoritesCount: statsAsync.maybeWhen(
          data: (stats) => stats.favoritesCount,
          orElse: () => mockProfileUser.favoritesCount,
        ),
        addressesCount: statsAsync.maybeWhen(
          data: (stats) => stats.addressesCount,
          orElse: () => mockProfileUser.addressesCount,
        ),
      ),
      orElse: () => mockProfileUser,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Text(
                'حسابي',
                textAlign: TextAlign.center,
                style: AppTextStyles.heading24.copyWith(fontSize: 22),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                children: [
                  if (profileAsync.isLoading)
                    const Padding(
                      padding: EdgeInsets.only(bottom: 16),
                      child: LinearProgressIndicator(),
                    ),
                  ProfileHeader(user: user),
                  const SizedBox(height: 16),
                  ...profileMenuItems.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ProfileMenuTile(
                        item: item,
                        onTap: () => _onMenuTap(item),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton(
                      onPressed: _logout,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side: const BorderSide(color: AppColors.error),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        'تسجيل الخروج',
                        style: AppTextStyles.body16.copyWith(
                          color: AppColors.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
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

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value,
            style: AppTextStyles.body16Primary.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(label, style: AppTextStyles.body16Secondary),
        ],
      ),
    );
  }
}
