import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';

class OrderTypePage extends StatefulWidget {
  const OrderTypePage({super.key});

  @override
  State<OrderTypePage> createState() => _OrderTypePageState();
}

class _OrderTypePageState extends State<OrderTypePage> {
  String _selectedType = 'delivery';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const BackButton(),
        title: Text('نوع الطلب', style: AppTextStyles.heading20),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'اختر طريقة استلام طلبك',
                      textAlign: TextAlign.right,
                      style: AppTextStyles.heading20,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'يمكنك اختيار التوصيل للمنزل أو الاستلام من الفرع',
                      textAlign: TextAlign.right,
                      style: AppTextStyles.body16Secondary,
                    ),
                    const SizedBox(height: 24),
                    _OrderTypeCard(
                      id: 'delivery',
                      title: 'توصيل للمنزل',
                      subtitle: 'يصلك الطلب خلال 30-45 دقيقة',
                      icon: Icons.delivery_dining_outlined,
                      isSelected: _selectedType == 'delivery',
                      onTap: () => setState(() => _selectedType = 'delivery'),
                    ),
                    const SizedBox(height: 12),
                    _OrderTypeCard(
                      id: 'pickup',
                      title: 'استلام من الفرع',
                      subtitle: 'استلم طلبك بنفسك من أقرب فرع',
                      icon: Icons.store_mall_directory_outlined,
                      isSelected: _selectedType == 'pickup',
                      onTap: () => setState(() => _selectedType = 'pickup'),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: AppButton(
                label: 'متابعة',
                onPressed: () => context.push(
                  '${AppRoutes.checkout}?type=$_selectedType',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderTypeCard extends StatelessWidget {
  const _OrderTypeCard({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected
          ? AppColors.primary.withValues(alpha: 0.08)
          : AppColors.cardBackground,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.inputBorder,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                color: isSelected ? AppColors.primary : AppColors.textMuted,
              ),
              const Spacer(),
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.right,
                      style: AppTextStyles.body16.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      textAlign: TextAlign.right,
                      style: AppTextStyles.body16Secondary.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
