import '../../data/models/auth_response.dart';

abstract class AuthRepository {
  /// تسجيل الدخول - SignIn
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  });

  /// إنشاء حساب جديد - SignUp
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  });

  /// تأكيد البريد الإلكتروني - ConfirmEmail
  Future<AuthResponse> confirmEmail({
    required String email,
    required String otp,
  });

  /// إعادة إرسال رمز التحقق - ResendEmail
  Future<void> resendEmail({required String email});

  /// نسيت كلمة المرور - ForgetPassword
  Future<void> forgetPassword({required String email});

  /// إعادة تعيين كلمة المرور - ResetPassword
  Future<AuthResponse> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
    required String confirmNewPassword,
  });

  /// تسجيل الخروج
  Future<void> logout();
}
