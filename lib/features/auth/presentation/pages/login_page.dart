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
import '../widgets/social_login_row.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref.read(authControllerProvider.notifier).signIn(
          email: _emailController.text.trim(),
          password: _passwordController.text,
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

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'مرحباً بك في\nنعمه سجل الدخول الأن',
              textAlign: TextAlign.center,
              style: AppTextStyles.heading24,
            ),
            const SizedBox(height: 32),
            AppTextField(
              label: 'بريدك الالكتروني',
              hint: 'أدخل بريدك الالكتروني',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            const SizedBox(height: 16),
            AppTextField(
              label: 'كلمة المرور',
              hint: '••••••••',
              controller: _passwordController,
              obscureText: _obscurePassword,
              validator: Validators.password,
              prefixIcon: IconButton(
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => context.push(AppRoutes.forgotPassword),
                  child: Text(
                    'نسيت كلمة المرور؟',
                    style: AppTextStyles.body16Primary,
                  ),
                ),
                Row(
                  children: [
                    Text('تذكرني', style: AppTextStyles.body16Primary),
                    Checkbox(
                      value: _rememberMe,
                      activeColor: Theme.of(context).colorScheme.primary,
                      onChanged: (value) =>
                          setState(() => _rememberMe = value ?? false),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Consumer(
              builder: (context, ref, child) {
                final authState = ref.watch(authControllerProvider);
                return AppButton(
                  label: 'تسجيل الدخول',
                  onPressed: authState.isLoading ? null : _submit,
                  isLoading: authState.isLoading,
                );
              },
            ),
            const SizedBox(height: 24),
            SocialLoginRow(
              highlightText: 'إنشاء حساب',
              onHighlightTap: () => context.push(AppRoutes.register),
            ),
          ],
        ),
      ),
    );
  }
}
