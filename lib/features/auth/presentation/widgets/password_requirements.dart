import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class PasswordRequirements extends StatelessWidget {
  const PasswordRequirements({
    super.key,
    required this.password,
  });

  final String password;

  bool get _hasMinLength => password.length >= 8;
  bool get _hasUppercase => password.contains(RegExp(r'[A-Z]'));
  bool get _hasNumber => password.contains(RegExp(r'[0-9]'));

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'يجب أن تحتوي كلمة المرور علي :',
            textAlign: TextAlign.right,
            style: AppTextStyles.body16,
          ),
          const SizedBox(height: 12),
          _RequirementRow(
            label: '8 أحرف علي الأقل .',
            met: _hasMinLength,
          ),
          _RequirementRow(
            label: 'حرف كبير واحد علي الأقل .',
            met: _hasUppercase,
          ),
          _RequirementRow(
            label: 'رقم واحد علي الأقل .',
            met: _hasNumber,
          ),
        ],
      ),
    );
  }
}

class _RequirementRow extends StatelessWidget {
  const _RequirementRow({
    required this.label,
    required this.met,
  });

  final String label;
  final bool met;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            label,
            style: AppTextStyles.body16.copyWith(
              color: met ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            met ? Icons.check_circle : Icons.circle_outlined,
            size: 16,
            color: met ? AppColors.primary : AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
