import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';

class AuthSuccessPage extends StatelessWidget {
  const AuthSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 155,
                height: 150,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 66,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'تم بنجاح!',
                style: AppTextStyles.heading24.copyWith(fontSize: 28),
              ),
              const SizedBox(height: 12),
              Text(
                'تم تغيير كلمة المرور بنجاح يمكنك الآن تسجيل الدخول بكلمة المرور الجديدة',
                textAlign: TextAlign.center,
                style: AppTextStyles.body16Secondary,
              ),
              const Spacer(),
              AppButton(
                label: 'تسجيل الدخول',
                onPressed: () => context.go(AppRoutes.login),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
