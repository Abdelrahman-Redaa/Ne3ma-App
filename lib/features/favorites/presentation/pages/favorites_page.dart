import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/data/neama_api_repository.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_network_image.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(favoritesProvider(null));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const BackButton(),
        title: Text('الأماكن المفضلة', style: AppTextStyles.heading20),
      ),
      body: favoritesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text(apiErrorMessage(error))),
        data: (items) {
          if (items.isEmpty) {
            return Center(
              child: Text(
                'لا توجد أماكن مفضلة',
                style: AppTextStyles.body16Secondary,
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              return Material(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: () => context.push(AppRoutes.restaurantDetails.replaceFirst(
                        ':id',
                        item.branchId.toString(),
                      )),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () async {
                            try {
                              await ref
                                  .read(neamaApiRepositoryProvider)
                                  .removeFavorite(item.id);
                              ref.invalidate(favoritesProvider(null));
                            } catch (error) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(apiErrorMessage(error))),
                                );
                              }
                            }
                          },
                          icon: const Icon(
                            Icons.favorite,
                            color: AppColors.primary,
                          ),
                        ),
                        const Spacer(),
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                item.name,
                                style: AppTextStyles.body16.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (item.mainSectionName != null) ...[
                                const SizedBox(height: 4),
                                Text(
                                  item.mainSectionName!,
                                  style: AppTextStyles.body16Secondary,
                                ),
                              ],
                              const SizedBox(height: 6),
                              Text(
                                item.distanceLabel,
                                style: AppTextStyles.body16Secondary,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: AppMediaImage(
                            imageUrl: item.logoUrl,
                            width: 72,
                            height: 72,
                            fit: BoxFit.cover,
                            fallback: Container(
                              width: 72,
                              height: 72,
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
            },
          );
        },
      ),
    );
  }
}
