import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_scaffold.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref.read(authControllerProvider.notifier).forgetPassword(
          email: _emailController.text.trim(),
        );

    if (!mounted) return;

    final authState = ref.read(authControllerProvider);

    if (success) {
      context.push(
        '${AppRoutes.verifyOtp}?flow=reset',
        extra: _emailController.text.trim(),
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
      onBack: () => context.pop(),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'نسيت كلمة المرور؟',
              textAlign: TextAlign.center,
              style: AppTextStyles.heading24,
            ),
            const SizedBox(height: 12),
            Text(
              'لا تقلق! أدخل بريدك الإلكتروني المسجل وسنرسل لك رمز التحقق',
              textAlign: TextAlign.center,
              style: AppTextStyles.body16Secondary,
            ),
            const SizedBox(height: 32),
            AppTextField(
              label: 'البريد الإلكتروني',
              hint: 'أدخل بريدك الالكتروني',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            const SizedBox(height: 24),
            Consumer(
              builder: (context, ref, child) {
                final authState = ref.watch(authControllerProvider);
                return AppButton(
                  label: 'إرسال رمز التحقق',
                  onPressed: authState.isLoading ? null : _submit,
                  isLoading: authState.isLoading,
                );
              },
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: () => context.go(AppRoutes.login),
                child: Text(
                  'تذكرت كلمة المرور؟ تسجيل الدخول',
                  style: AppTextStyles.body16Primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
