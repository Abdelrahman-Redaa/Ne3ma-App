import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class CustomerStory {
  const CustomerStory({
    required this.id,
    required this.name,
    this.imageUrl,
    this.avatarColor,
  });

  final String id;
  final String name;
  final String? imageUrl;
  final Color? avatarColor;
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
          height: 78,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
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
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [AppColors.primary, Color(0xFF0D9A72)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.cardBackground,
          ),
          padding: const EdgeInsets.all(2),
          child: CircleAvatar(
            backgroundColor: story.avatarColor ?? AppColors.primary.withValues(alpha: 0.15),
            backgroundImage:
                story.imageUrl != null ? NetworkImage(story.imageUrl!) : null,
            child: story.imageUrl == null
                ? Text(
                    initial,
                    style: AppTextStyles.body16Primary.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
