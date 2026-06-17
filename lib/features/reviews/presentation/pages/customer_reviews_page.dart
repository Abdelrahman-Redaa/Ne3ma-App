import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_network_image.dart';

class CustomerReviewsPage extends ConsumerWidget {
  const CustomerReviewsPage({super.key, required this.targetId});

  final String targetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchId = int.tryParse(targetId) ?? 0;
    final reviewsAsync = ref.watch(branchReviewsProvider(branchId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const BackButton(),
        title: Text('تقييمات العملاء', style: AppTextStyles.heading20),
      ),
      body: reviewsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text(apiErrorMessage(error))),
        data: (reviews) {
          if (reviews.isEmpty) {
            return Center(
              child: Text(
                'لا توجد تقييمات حالياً',
                style: AppTextStyles.body16Secondary,
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: reviews
                .map(
                  (review) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              if (review.date != null)
                                Text(
                                  review.date!,
                                  style: AppTextStyles.body16Muted
                                      .copyWith(fontSize: 12),
                                ),
                              Row(
                                children: [
                                  Text(
                                    review.rating.toStringAsFixed(1),
                                    style: AppTextStyles.body16.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.star,
                                    size: 18,
                                    color: Color(0xFFFFB800),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            review.customerName,
                            textAlign: TextAlign.right,
                            style: AppTextStyles.body16Primary.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            review.comment,
                            textAlign: TextAlign.right,
                            style: AppTextStyles.body16Secondary,
                          ),
                          if (review.imageUrl != null) ...[
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: AppMediaImage(
                                imageUrl: review.imageUrl,
                                height: 160,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}
