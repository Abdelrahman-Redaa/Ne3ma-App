import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/store_item.dart';
import '../routing/app_routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_bottom_nav_bar.dart';
import '../widgets/filter_chips_row.dart';
import '../widgets/store_card.dart';
import '../../features/home/presentation/widgets/home_search_bar.dart';

class CatalogListPage extends StatefulWidget {
  const CatalogListPage({
    super.key,
    required this.title,
    required this.stores,
    required this.onStoreTap,
    this.fallbackIcon = Icons.storefront_outlined,
  });

  final String title;
  final List<StoreItem> stores;
  final ValueChanged<StoreItem> onStoreTap;
  final IconData fallbackIcon;

  @override
  State<CatalogListPage> createState() => _CatalogListPageState();
}

class _CatalogListPageState extends State<CatalogListPage> {
  String _selectedFilter = 'all';
  int _navIndex = 0;

  static const _filters = [
    FilterChipItem(id: 'all', label: 'الكل'),
    FilterChipItem(id: 'nearest', label: 'الاقرب'),
    FilterChipItem(id: 'top_rated', label: 'الأعلى تقييماً'),
  ];

  List<StoreItem> get _items {
    final items = List<StoreItem>.from(widget.stores);

    switch (_selectedFilter) {
      case 'nearest':
        items.sort(
          (a, b) => double.parse(a.distance.split(' ').first).compareTo(
                double.parse(b.distance.split(' ').first),
              ),
        );
      case 'top_rated':
        items.sort((a, b) => b.rating.compareTo(a.rating));
      case 'all':
        break;
    }

    return items;
  }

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
        context.push(AppRoutes.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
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
                      widget.title,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading24.copyWith(fontSize: 22),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: HomeSearchBar(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FilterChipsRow(
                items: _filters,
                selectedId: _selectedFilter,
                onSelected: (id) => setState(() => _selectedFilter = id),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: _items.length,
                separatorBuilder: (context, index) => const SizedBox(height: 24),
                itemBuilder: (context, index) {
                  final store = _items[index];
                  return StoreCard(
                    name: store.name,
                    distance: store.distance,
                    hours: store.hours,
                    imageAsset: store.imageAsset,
                    fallbackIcon: widget.fallbackIcon,
                    onTap: () => widget.onStoreTap(store),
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
