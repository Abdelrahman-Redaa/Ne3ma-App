import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_text_field.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.child,
    this.showBack = false,
    this.onBack,
    this.showLogo = true,
  });

  final Widget child;
  final bool showBack;
  final VoidCallback? onBack;
  final bool showLogo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 8),
              if (showBack)
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                  ),
                )
              else
                const SizedBox(height: 48),
              if (showLogo) ...[
                const AppLogo(),
                const SizedBox(height: 24),
              ],
              AuthCard(child: child),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
