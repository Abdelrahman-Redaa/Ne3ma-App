import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class SocialLoginRow extends StatelessWidget {
  const SocialLoginRow({
    super.key,
    this.footerText = 'أو سجل الدخول بإستخدام',
    this.highlightText,
    this.onHighlightTap,
  });

  final String footerText;
  final String? highlightText;
  final VoidCallback? onHighlightTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (highlightText != null)
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: AppTextStyles.body16Muted,
              children: [
                TextSpan(
                  text: highlightText,
                  style: AppTextStyles.body16Primary,
                  recognizer: TapGestureRecognizer()..onTap = onHighlightTap,
                ),
                TextSpan(text: ' $footerText'),
              ],
            ),
          )
        else
          Text(
            footerText,
            textAlign: TextAlign.center,
            style: AppTextStyles.body16Muted,
          ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialButton(icon: Icons.g_mobiledata, onTap: () {}),
            const SizedBox(width: 16),
            _SocialButton(icon: Icons.facebook, onTap: () {}),
            const SizedBox(width: 16),
            _SocialButton(icon: Icons.apple, onTap: () {}),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: AppColors.socialButtonBackground,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Icon(icon, size: 32),
      ),
    );
  }
}
