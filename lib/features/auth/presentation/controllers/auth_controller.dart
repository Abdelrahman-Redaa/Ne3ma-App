import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';

/// حالة المصادقة
class AuthState {
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;

  AuthState({
    this.isLoading = false,
    this.errorMessage,
    this.successMessage,
  });

  AuthState copyWith({
    bool? isLoading,
    String? errorMessage,
    String? successMessage,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }
}

/// مزود حالة المصادقة
final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  return AuthController(ref.watch(authRepositoryProvider));
});

class AuthController extends StateNotifier<AuthState> {
  AuthController(this._authRepository) : super(AuthState());

  final AuthRepository _authRepository;

  /// تسجيل الدخول
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await _authRepository.signIn(
        email: email,
        password: password,
      );

      state = state.copyWith(
        isLoading: false,
        successMessage: 'تم تسجيل الدخول بنجاح',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _getErrorMessage(e),
      );
      return false;
    }
  }

  /// إنشاء حساب جديد
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await _authRepository.signUp(
        name: name,
        email: email,
        password: password,
      );

      state = state.copyWith(
        isLoading: false,
        successMessage: 'تم إنشاء الحساب بنجاح. يرجى التحقق من بريدك الإلكتروني',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _getErrorMessage(e),
      );
      return false;
    }
  }

  /// تأكيد البريد الإلكتروني
  Future<bool> confirmEmail({
    required String email,
    required String otp,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await _authRepository.confirmEmail(
        email: email,
        otp: otp,
      );

      state = state.copyWith(
        isLoading: false,
        successMessage: 'تم تأكيد البريد الإلكتروني بنجاح',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _getErrorMessage(e),
      );
      return false;
    }
  }

  /// إعادة إرسال رمز التحقق
  Future<bool> resendEmail({required String email}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await _authRepository.resendEmail(email: email);

      state = state.copyWith(
        isLoading: false,
        successMessage: 'تم إعادة إرسال رمز التحقق بنجاح',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _getErrorMessage(e),
      );
      return false;
    }
  }

  /// نسيت كلمة المرور
  Future<bool> forgetPassword({required String email}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await _authRepository.forgetPassword(email: email);

      state = state.copyWith(
        isLoading: false,
        successMessage: 'تم إرسال رمز إعادة تعيين كلمة المرور إلى بريدك الإلكتروني',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _getErrorMessage(e),
      );
      return false;
    }
  }

  /// إعادة تعيين كلمة المرور
  Future<bool> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await _authRepository.resetPassword(
        email: email,
        otp: otp,
        newPassword: newPassword,
        confirmNewPassword: confirmNewPassword,
      );

      state = state.copyWith(
        isLoading: false,
        successMessage: 'تم إعادة تعيين كلمة المرور بنجاح',
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _getErrorMessage(e),
      );
      return false;
    }
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    await _authRepository.logout();
    state = state.copyWith(isLoading: false);
  }

  /// إعادة تعيين رسائل الخطأ والنجاح
  void clearMessages() {
    state = state.copyWith(errorMessage: null, successMessage: null);
  }

  /// استخراج رسالة الخطأ
  String _getErrorMessage(dynamic error) {
    if (error.toString().contains('email')) {
      return 'البريد الإلكتروني غير صحيح';
    } else if (error.toString().contains('password')) {
      return 'كلمة المرور غير صحيحة';
    } else if (error.toString().contains('network')) {
      return 'خطأ في الاتصال بالإنترنت';
    } else if (error.toString().contains('400')) {
      return 'بيانات غير صحيحة';
    } else if (error.toString().contains('401')) {
      return 'بيانات الدخول غير صحيحة';
    } else if (error.toString().contains('404')) {
      return 'الحساب غير موجود';
    } else if (error.toString().contains('500')) {
      return 'خطأ في الخادم، يرجى المحاولة لاحقاً';
    }
    return 'حدث خطأ، يرجى المحاولة مرة أخرى';
  }
}
