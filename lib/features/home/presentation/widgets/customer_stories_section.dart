import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_asset_image.dart';
import '../../../../core/widgets/app_network_image.dart';

class CustomerStory {
  const CustomerStory({
    required this.id,
    required this.name,
    this.imageAsset = '',
    this.imageUrl,
  });

  final String id;
  final String name;
  final String imageAsset;
  final String? imageUrl;
}

class CustomerStoriesSection extends StatelessWidget {
  const CustomerStoriesSection({
    super.key,
    required this.stories,
    this.onStoryTap,
  });

  final List<CustomerStory> stories;
  final ValueChanged<CustomerStory>? onStoryTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'تقييمات العملاء',
          textAlign: TextAlign.right,
          style: AppTextStyles.heading20,
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 70,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            reverse: true,
            itemCount: stories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final story = stories[index];
              return _StoryAvatar(
                story: story,
                onTap: () => onStoryTap?.call(story),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _StoryAvatar extends StatelessWidget {
  const _StoryAvatar({
    required this.story,
    this.onTap,
  });

  final CustomerStory story;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final initial = story.name.isNotEmpty ? story.name.characters.first : '?';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70,
        height: 70,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        child: ClipOval(
          child: AppMediaImage(
            imageUrl: story.imageUrl,
            assetPath: story.imageAsset.isEmpty ? null : story.imageAsset,
            width: 66,
            height: 66,
            fit: BoxFit.cover,
            fallback: CircleAvatar(
              backgroundColor: AppColors.primary.withValues(alpha: 0.15),
              child: Text(
                initial,
                style: AppTextStyles.body16Primary.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
