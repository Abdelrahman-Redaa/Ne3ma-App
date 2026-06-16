import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../widgets/customer_stories_section.dart';
import '../widgets/home_category_grid.dart';
import '../widgets/home_header.dart';
import '../widgets/home_promo_banner.dart';
import '../widgets/home_search_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _navIndex = 0;

  static const _stories = [
    CustomerStory(id: '1', name: 'حسن', avatarColor: Color(0xFFD4F0E6)),
    CustomerStory(id: '2', name: 'سارة', avatarColor: Color(0xFFE8F8F2)),
    CustomerStory(id: '3', name: 'أحمد', avatarColor: Color(0xFFB8E8D8)),
    CustomerStory(id: '4', name: 'منى', avatarColor: Color(0xFFCDEFD9)),
  ];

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
                  CustomerStoriesSection(
                    stories: _stories,
                    onStoryTap: (story) => context.push(
                      AppRoutes.customerReviews.replaceFirst(':id', story.id),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const HomePromoBanner(),
                  const SizedBox(height: 20),
                  HomeCategoryGrid(
                    categories: [
                      HomeCategory(
                        label: 'سوبر ماركت',
                        icon: Icons.local_grocery_store_outlined,
                        onTap: () => context.push(AppRoutes.supermarket),
                      ),
                      HomeCategory(
                        label: 'مطاعم',
                        icon: Icons.restaurant_outlined,
                        onTap: () => context.push(AppRoutes.restaurants),
                      ),
                      HomeCategory(
                        label: 'سوق المستخدمين',
                        icon: Icons.storefront_outlined,
                        onTap: () => context.push(AppRoutes.marketplace),
                      ),
                      HomeCategory(
                        label: 'عناية وجمال',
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
