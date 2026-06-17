import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/catalog_models.dart';
import '../network/api_exception.dart';
import '../providers/api_providers.dart';
import '../routing/app_routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/catalog_mappers.dart';
import '../widgets/app_bottom_nav_bar.dart';
import '../widgets/filter_chips_row.dart';
import '../widgets/store_card.dart';
import '../../features/home/presentation/widgets/home_search_bar.dart';

class ApiCatalogListPage extends ConsumerStatefulWidget {
  const ApiCatalogListPage({
    super.key,
    required this.title,
    required this.categoryKey,
    required this.detailsRoute,
    this.fallbackIcon = Icons.storefront_outlined,
  });

  final String title;
  final String categoryKey;
  final String detailsRoute;
  final IconData fallbackIcon;

  @override
  ConsumerState<ApiCatalogListPage> createState() => _ApiCatalogListPageState();
}

class _ApiCatalogListPageState extends ConsumerState<ApiCatalogListPage> {
  String _selectedFilter = 'all';
  String _search = '';
  int _navIndex = 0;

  static const _filters = [
    FilterChipItem(id: 'all', label: 'الكل'),
    FilterChipItem(id: 'nearest', label: 'الاقرب'),
    FilterChipItem(id: 'top_rated', label: 'الأعلى تقييماً'),
  ];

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
    final sectionsAsync = ref.watch(mainSectionsProvider);
    final mainSectionId = sectionsAsync.maybeWhen(
      data: (sections) => mainSectionIdForCategory(sections, widget.categoryKey),
      orElse: () => CatalogMappers.defaultMainSectionId(widget.categoryKey),
    );

    final query = NearBranchesQuery(
      mainSectionId: mainSectionId,
      search: _search.isEmpty ? null : _search,
      sort: CatalogMappers.branchSortFromFilter(_selectedFilter),
    );

    final branchesAsync = ref.watch(nearBranchesProvider(query));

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
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: HomeSearchBar(
                onChanged: (value) => setState(() => _search = value.trim()),
              ),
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
              child: branchesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => _ErrorState(
                  message: apiErrorMessage(error),
                  onRetry: () => ref.invalidate(nearBranchesProvider(query)),
                ),
                data: (branches) {
                  if (branches.isEmpty) {
                    return Center(
                      child: Text(
                        'لا توجد فروع متاحة حالياً',
                        style: AppTextStyles.body16Secondary,
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(nearBranchesProvider(query));
                      await ref.read(nearBranchesProvider(query).future);
                    },
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      itemCount: branches.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 24),
                      itemBuilder: (context, index) {
                        final branch = branches[index];
                        final store = CatalogMappers.branchToStoreItem(branch);
                        return StoreCard(
                          name: store.name,
                          distance: store.distance,
                          hours: store.hours,
                          imageAsset: store.imageAsset,
                          fallbackIcon: widget.fallbackIcon,
                          onTap: () => context.push(
                            widget.detailsRoute.replaceFirst(
                              ':id',
                              branch.id.toString(),
                            ),
                          ),
                        );
                      },
                    ),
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

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            TextButton(onPressed: onRetry, child: const Text('إعادة المحاولة')),
          ],
        ),
      ),
    );
  }
}
