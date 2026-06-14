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

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _acceptedTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يجب الموافقة على شروط الخدمة')),
      );
      return;
    }
    if (!_formKey.currentState!.validate()) return;

    final success = await ref.read(authControllerProvider.notifier).signUp(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );

    if (!mounted) return;

    final authState = ref.read(authControllerProvider);

    if (success) {
      context.push(
        AppRoutes.verifyOtp,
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
              'إنشاء حساب',
              textAlign: TextAlign.center,
              style: AppTextStyles.heading24,
            ),
            const SizedBox(height: 32),
            AppTextField(
              label: 'الإسم',
              hint: 'أدخل اسمك',
              controller: _nameController,
              validator: (value) => Validators.required(value, fieldName: 'الإسم'),
            ),
            const SizedBox(height: 16),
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
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => context.go(AppRoutes.login),
                  child: Text(
                    'هل لديك حساب؟',
                    style: AppTextStyles.body16Primary,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      'أوافق علي شروط الخدمة',
                      style: AppTextStyles.body16,
                    ),
                    Checkbox(
                      value: _acceptedTerms,
                      activeColor: Theme.of(context).colorScheme.primary,
                      onChanged: (value) =>
                          setState(() => _acceptedTerms = value ?? false),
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
                  label: 'إنشاء حساب',
                  onPressed: authState.isLoading ? null : _submit,
                  isLoading: authState.isLoading,
                );
              },
            ),
            const SizedBox(height: 24),
            const SocialLoginRow(),
          ],
        ),
      ),
    );
  }
}
