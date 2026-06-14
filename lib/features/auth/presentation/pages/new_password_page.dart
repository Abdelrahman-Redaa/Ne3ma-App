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
import '../widgets/password_requirements.dart';

class NewPasswordPage extends ConsumerStatefulWidget {
  const NewPasswordPage({super.key});

  @override
  ConsumerState<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends ConsumerState<NewPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  String? _email;
  String? _otp;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // الحصول على البريد الإلكتروني و OTP من الـ extra params
    final extra = GoRouterState.of(context).extra;
    if (extra is Map<String, dynamic>) {
      _email = extra['email'] as String?;
      _otp = extra['otp'] as String?;
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _confirmValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'تأكيد كلمة المرور مطلوب';
    }
    if (value != _passwordController.text) {
      return 'كلمتا المرور غير متطابقتين';
    }
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_email == null || _otp == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('خطأ: بيانات غير كاملة'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final success = await ref.read(authControllerProvider.notifier).resetPassword(
          email: _email!,
          otp: _otp!,
          newPassword: _passwordController.text,
          confirmNewPassword: _confirmController.text,
        );

    if (!mounted) return;

    final authState = ref.read(authControllerProvider);

    if (success) {
      context.go(AppRoutes.authSuccess);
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
              'كلمة المرور الجديدة',
              textAlign: TextAlign.center,
              style: AppTextStyles.heading24,
            ),
            const SizedBox(height: 12),
            Text(
              'أدخل كلمة المرور الجديدة الخاصة بك تأكد من أنها قوية وآمنة',
              textAlign: TextAlign.center,
              style: AppTextStyles.body16Secondary,
            ),
            const SizedBox(height: 32),
            AppTextField(
              label: 'كلمة المرور الجديدة',
              hint: '••••••••',
              controller: _passwordController,
              obscureText: _obscurePassword,
              validator: Validators.password,
              onChanged: (_) => setState(() {}),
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
            AppTextField(
              label: 'تأكيد كلمة المرور',
              hint: '••••••••',
              controller: _confirmController,
              obscureText: _obscureConfirm,
              validator: _confirmValidator,
              prefixIcon: IconButton(
                icon: Icon(
                  _obscureConfirm
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                onPressed: () =>
                    setState(() => _obscureConfirm = !_obscureConfirm),
              ),
            ),
            const SizedBox(height: 16),
            PasswordRequirements(password: _passwordController.text),
            const SizedBox(height: 24),
            Consumer(
              builder: (context, ref, child) {
                final authState = ref.watch(authControllerProvider);
                return AppButton(
                  label: 'إعادة تعيين كلمة المرور',
                  onPressed: authState.isLoading ? null : _submit,
                  isLoading: authState.isLoading,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
