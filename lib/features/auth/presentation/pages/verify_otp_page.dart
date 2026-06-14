import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/otp_input.dart';

class VerifyOtpPage extends ConsumerStatefulWidget {
  const VerifyOtpPage({super.key});

  @override
  ConsumerState<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends ConsumerState<VerifyOtpPage> {
  String _otp = '';
  String? _email;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // الحصول على البريد الإلكتروني من الـ extra params
    final extra = GoRouterState.of(context).extra;
    if (extra is String) {
      _email = extra;
    }
  }

  Future<void> _submit() async {
    if (_otp.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('أدخل رمز التحقق كاملاً')),
      );
      return;
    }

    if (_email == null || _email!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('خطأ: البريد الإلكتروني غير موجود')),
      );
      return;
    }

    final flow = GoRouterState.of(context).uri.queryParameters['flow'];
    
    if (flow == 'reset') {
      // في حالة إعادة تعيين كلمة المرور، ننتقل مباشرة لصفحة كلمة المرور الجديدة
      context.push(
        AppRoutes.newPassword,
        extra: {'email': _email, 'otp': _otp},
      );
    } else {
      // في حالة تأكيد البريد الإلكتروني
      final success = await ref.read(authControllerProvider.notifier).confirmEmail(
            email: _email!,
            otp: _otp,
          );

      if (!mounted) return;

      final authState = ref.read(authControllerProvider);

      if (success) {
        context.go(AppRoutes.home);
      } else if (authState.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authState.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _resendCode() async {
    if (_email == null || _email!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('خطأ: البريد الإلكتروني غير موجود')),
      );
      return;
    }

    final success = await ref.read(authControllerProvider.notifier).resendEmail(
          email: _email!,
        );

    if (!mounted) return;

    final authState = ref.read(authControllerProvider);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم إرسال الرمز مرة أخرى'),
          backgroundColor: Colors.green,
        ),
      );
    } else if (authState.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(authState.errorMessage!),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      showBack: true,
      showLogo: false,
      onBack: () => context.pop(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'رمز التحقق',
            textAlign: TextAlign.center,
            style: AppTextStyles.heading24,
          ),
          const SizedBox(height: 16),
          Text(
            'الرجاء إدخال الرمز الذي أرسلناه للتو إلي البريد الإلكتروني',
            textAlign: TextAlign.center,
            style: AppTextStyles.body16Secondary,
          ),
          const SizedBox(height: 32),
          OtpInput(onCompleted: (code) => setState(() => _otp = code)),
          const SizedBox(height: 24),
          Text(
            'لم تستلم الرمز ؟',
            textAlign: TextAlign.center,
            style: AppTextStyles.body16,
          ),
          const SizedBox(height: 8),
          Center(
            child: GestureDetector(
              onTap: _resendCode,
              child: Text(
                'إعادة إرسال الرمز',
                style: AppTextStyles.body16Primary.copyWith(
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Consumer(
            builder: (context, ref, child) {
              final authState = ref.watch(authControllerProvider);
              return AppButton(
                label: 'تحقق',
                onPressed: authState.isLoading ? null : _submit,
                isLoading: authState.isLoading,
              );
            },
          ),
        ],
      ),
    );
  }
}
