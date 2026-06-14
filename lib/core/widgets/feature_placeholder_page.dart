import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

/// Temporary scaffold used until a feature screen is fully implemented.
class FeaturePlaceholderPage extends StatelessWidget {
  const FeaturePlaceholderPage({
    super.key,
    required this.title,
    this.subtitle,
  });

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: AppTextStyles.heading24),
              if (subtitle != null) ...[
                const SizedBox(height: 12),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body16Secondary,
                ),
              ],
              const SizedBox(height: 8),
              Text(
                'سيتم ربط هذه الشاشة بالـ UI والـ backend',
                textAlign: TextAlign.center,
                style: AppTextStyles.body16Muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
