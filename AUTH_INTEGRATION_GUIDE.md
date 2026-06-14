# دليل ربط Auth APIs

## ملخص التغييرات

تم ربط Auth APIs من الباك اند بنجاح مع التطبيق. البيانات مأخوذة من ملف Postman Collection الموجود في مجلد `Api_Post man`.

## الـ APIs المربوطة

### 1. تسجيل حساب جديد (SignUp)
- **Endpoint**: `POST /Api/Account/SignUp`
- **البيانات المطلوبة**:
  - `name`: اسم المستخدم
  - `email`: البريد الإلكتروني
  - `password`: كلمة المرور

### 2. تسجيل الدخول (SignIn)
- **Endpoint**: `POST /Api/Account/SignIn`
- **البيانات المطلوبة**:
  - `email`: البريد الإلكتروني
  - `password`: كلمة المرور
- **الاستجابة**: 
  - `name`: اسم المستخدم
  - `email`: البريد الإلكتروني
  - `token`: رمز المصادقة

### 3. تأكيد البريد الإلكتروني (ConfirmEmail)
- **Endpoint**: `POST /Api/Account/ConfirmEmail`
- **البيانات المطلوبة**:
  - `email`: البريد الإلكتروني
  - `otp`: رمز التحقق (4 أرقام)
- **الاستجابة**: نفس استجابة SignIn

### 4. إعادة إرسال رمز التحقق (ResendEmail)
- **Endpoint**: `POST /Api/Account/ResendEmail`
- **البيانات المطلوبة**:
  - `email`: البريد الإلكتروني

### 5. نسيت كلمة المرور (ForgetPassword)
- **Endpoint**: `POST /Api/Account/ForgetPassword`
- **البيانات المطلوبة**:
  - `email`: البريد الإلكتروني

### 6. إعادة تعيين كلمة المرور (ResetPassword)
- **Endpoint**: `POST /Api/Account/ResetPasword`
- **البيانات المطلوبة**:
  - `email`: البريد الإلكتروني
  - `otp`: رمز التحقق
  - `newPassword`: كلمة المرور الجديدة
  - `confirmNewPassword`: تأكيد كلمة المرور
- **الاستجابة**: نفس استجابة SignIn

## الملفات المضافة/المعدلة

### 1. Models
- `lib/features/auth/data/models/auth_request.dart` - نماذج الطلبات
- `lib/features/auth/data/models/auth_response.dart` - نماذج الاستجابات

### 2. Repository
- `lib/features/auth/domain/repositories/auth_repository.dart` - واجهة Repository محدثة
- `lib/features/auth/data/repositories/auth_repository_impl.dart` - تنفيذ Repository مع الـ APIs الحقيقية

### 3. Controller
- `lib/features/auth/presentation/controllers/auth_controller.dart` - Controller للتعامل مع حالة المصادقة

### 4. Storage
- `lib/core/network/token_storage.dart` - محدث بوظائف حفظ التوكن ومعلومات المستخدم
- `lib/core/constants/storage_keys.dart` - محدث بمفاتيح التخزين الجديدة

## كيفية الاستخدام في الصفحات

### مثال: صفحة تسجيل الدخول

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';

class LoginPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    final authController = ref.read(authControllerProvider.notifier);

    return Scaffold(
      body: Column(
        children: [
          // عرض مؤشر التحميل
          if (authState.isLoading)
            CircularProgressIndicator(),
          
          // عرض رسالة الخطأ
          if (authState.errorMessage != null)
            Text(authState.errorMessage!),
          
          // زر تسجيل الدخول
          ElevatedButton(
            onPressed: authState.isLoading ? null : () async {
              final success = await authController.signIn(
                email: emailController.text,
                password: passwordController.text,
              );
              
              if (success) {
                // الانتقال إلى الصفحة الرئيسية
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
            child: Text('تسجيل الدخول'),
          ),
        ],
      ),
    );
  }
}
```

### مثال: صفحة التسجيل

```dart
ElevatedButton(
  onPressed: () async {
    final success = await authController.signUp(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
    );
    
    if (success) {
      // الانتقال إلى صفحة التحقق من OTP
      Navigator.pushNamed(
        context, 
        '/verify-otp',
        arguments: emailController.text,
      );
    }
  },
  child: Text('إنشاء حساب'),
);
```

### مثال: صفحة التحقق من OTP

```dart
ElevatedButton(
  onPressed: () async {
    final success = await authController.confirmEmail(
      email: email, // من arguments
      otp: otpController.text,
    );
    
    if (success) {
      // الانتقال إلى صفحة النجاح
      Navigator.pushReplacementNamed(context, '/auth-success');
    }
  },
  child: Text('تأكيد'),
);

// زر إعادة الإرسال
TextButton(
  onPressed: () async {
    await authController.resendEmail(email: email);
  },
  child: Text('إعادة إرسال الرمز'),
);
```

### مثال: نسيت كلمة المرور

```dart
// صفحة إدخال البريد الإلكتروني
ElevatedButton(
  onPressed: () async {
    final success = await authController.forgetPassword(
      email: emailController.text,
    );
    
    if (success) {
      // الانتقال إلى صفحة إدخال كلمة المرور الجديدة
      Navigator.pushNamed(
        context,
        '/new-password',
        arguments: emailController.text,
      );
    }
  },
  child: Text('إرسال'),
);

// صفحة إعادة تعيين كلمة المرور
ElevatedButton(
  onPressed: () async {
    final success = await authController.resetPassword(
      email: email,
      otp: otpController.text,
      newPassword: passwordController.text,
      confirmNewPassword: confirmPasswordController.text,
    );
    
    if (success) {
      // الانتقال إلى صفحة النجاح
      Navigator.pushReplacementNamed(context, '/auth-success');
    }
  },
  child: Text('إعادة تعيين كلمة المرور'),
);
```

## ملاحظات مهمة

1. **Base URL**: يجب تعيين الـ Base URL الصحيح في `lib/core/constants/app_constants.dart`:
   ```dart
   static const String apiBaseUrl = 'YOUR_API_BASE_URL';
   ```

2. **Token Storage**: يتم حفظ التوكن تلقائياً بعد نجاح:
   - تسجيل الدخول (SignIn)
   - تأكيد البريد الإلكتروني (ConfirmEmail)
   - إعادة تعيين كلمة المرور (ResetPassword)

3. **التحقق من حالة تسجيل الدخول**:
   ```dart
   final tokenStorage = ref.read(tokenStorageProvider);
   final isLoggedIn = await tokenStorage.isLoggedIn();
   ```

4. **تسجيل الخروج**:
   ```dart
   await authController.logout();
   Navigator.pushReplacementNamed(context, '/login');
   ```

5. **رسائل الخطأ**: يتم معالجة رسائل الخطأ تلقائياً في الـ Controller وعرضها باللغة العربية.

## الخطوات التالية

لإكمال ربط الـ Auth في التطبيق:

1. تحديث صفحة `login_page.dart` لاستخدام `authControllerProvider`
2. تحديث صفحة `register_page.dart` لاستخدام `authControllerProvider`
3. تحديث صفحة `verify_otp_page.dart` لاستخدام `authControllerProvider`
4. تحديث صفحة `forgot_password_page.dart` لاستخدام `authControllerProvider`
5. تحديث صفحة `new_password_page.dart` لاستخدام `authControllerProvider`
6. إضافة الـ Base URL الصحيح في app_constants.dart
7. اختبار جميع سيناريوهات المصادقة

## مثال كامل لتحديث صفحة Login

يمكنك نسخ هذا الكود ولصقه في `lib/features/auth/presentation/pages/login_page.dart` وتعديله حسب الحاجة.
