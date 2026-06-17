import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/home_assets.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../widgets/customer_stories_section.dart';
import '../widgets/home_category_grid.dart';
import '../widgets/home_header.dart';
import '../widgets/home_promo_banner.dart';
import '../widgets/home_search_bar.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _navIndex = 0;

  void _onNavTap(int index) {
    if (index == _navIndex) return;
    setState(() => _navIndex = index);

    switch (index) {
      case 0:
        break;
      case 1:
        context.push(AppRoutes.cart);
      case 2:
        context.push(AppRoutes.orders);
      case 3:
        context.push(AppRoutes.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    final storiesAsync = ref.watch(reviewStoriesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                children: [
                  HomeHeader(
                    onLocationTap: () => context.push(AppRoutes.addAddress),
                  ),
                  const SizedBox(height: 16),
                  const HomeSearchBar(),
                  const SizedBox(height: 20),
                  storiesAsync.when(
                    loading: () => const CustomerStoriesSection(stories: []),
                    error: (_, __) => CustomerStoriesSection(
                      stories: _fallbackStories,
                      onStoryTap: (story) => context.push(
                        AppRoutes.customerReviews.replaceFirst(':id', story.id),
                      ),
                    ),
                    data: (stories) => CustomerStoriesSection(
                      stories: stories
                          .map(
                            (story) => CustomerStory(
                              id: story.branchId?.toString() ?? story.id,
                              name: story.customerName,
                              imageUrl: story.imageUrl,
                            ),
                          )
                          .toList(),
                      onStoryTap: (story) => context.push(
                        AppRoutes.customerReviews.replaceFirst(':id', story.id),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const HomePromoBanner(),
                  const SizedBox(height: 20),
                  HomeCategoryGrid(
                    categories: [
                      HomeCategory(
                        label: 'سوبر ماركت',
                        imageAsset: HomeAssets.categorySupermarket,
                        icon: Icons.local_grocery_store_outlined,
                        onTap: () => context.push(AppRoutes.supermarket),
                      ),
                      HomeCategory(
                        label: 'مطاعم',
                        imageAsset: HomeAssets.categoryRestaurants,
                        icon: Icons.restaurant_outlined,
                        onTap: () => context.push(AppRoutes.restaurants),
                      ),
                      HomeCategory(
                        label: 'سوق المستخدمين',
                        imageAsset: HomeAssets.categoryMarketplace,
                        icon: Icons.storefront_outlined,
                        onTap: () => context.push(AppRoutes.marketplace),
                      ),
                      HomeCategory(
                        label: 'عناية وجمال',
                        imageAsset: HomeAssets.categoryBeauty,
                        icon: Icons.spa_outlined,
                        onTap: () => context.push(AppRoutes.beauty),
                      ),
                    ],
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

const _fallbackStories = [
  CustomerStory(id: '1', name: 'حسن', imageAsset: HomeAssets.story1),
  CustomerStory(id: '2', name: 'سارة', imageAsset: HomeAssets.story2),
  CustomerStory(id: '3', name: 'أحمد', imageAsset: HomeAssets.story3),
  CustomerStory(id: '4', name: 'منى', imageAsset: HomeAssets.story4),
];
