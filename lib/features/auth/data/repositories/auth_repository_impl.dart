import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/token_storage.dart';
import '../../../../core/utils/json_parser.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/auth_request.dart';
import '../models/auth_response.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    ref.watch(apiClientProvider),
    ref.watch(tokenStorageProvider),
  );
});

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._apiClient, this._tokenStorage);

  final ApiClient _apiClient;
  final TokenStorage _tokenStorage;

  @override
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    final request = SignInRequest(email: email, password: password);
    final response = await _apiClient.post(
      ApiEndpoints.signIn,
      data: request.toJson(),
    );

    final authResponse = AuthResponse.fromJson(parseMap(response.data));
    
    // حفظ التوكن
    await _tokenStorage.saveToken(authResponse.token);
    await _tokenStorage.saveUserInfo(
      name: authResponse.name,
      email: authResponse.email,
    );

    return authResponse;
  }

  @override
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final request = SignUpRequest(
      name: name,
      email: email,
      password: password,
    );
    await _apiClient.post(
      ApiEndpoints.signUp,
      data: request.toJson(),
    );
  }

  @override
  Future<AuthResponse> confirmEmail({
    required String email,
    required String otp,
  }) async {
    final request = ConfirmEmailRequest(email: email, otp: otp);
    final response = await _apiClient.post(
      ApiEndpoints.confirmEmail,
      data: request.toJson(),
    );

    final authResponse = AuthResponse.fromJson(parseMap(response.data));
    
    // حفظ التوكن
    await _tokenStorage.saveToken(authResponse.token);
    await _tokenStorage.saveUserInfo(
      name: authResponse.name,
      email: authResponse.email,
    );

    return authResponse;
  }

  @override
  Future<void> resendEmail({required String email}) async {
    final request = ResendEmailRequest(email: email);
    await _apiClient.post(
      ApiEndpoints.resendEmail,
      data: request.toJson(),
    );
  }

  @override
  Future<void> forgetPassword({required String email}) async {
    final request = ForgetPasswordRequest(email: email);
    await _apiClient.post(
      ApiEndpoints.forgetPassword,
      data: request.toJson(),
    );
  }

  @override
  Future<AuthResponse> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    final request = ResetPasswordRequest(
      email: email,
      otp: otp,
      newPassword: newPassword,
      confirmNewPassword: confirmNewPassword,
    );
    final response = await _apiClient.post(
      ApiEndpoints.resetPassword,
      data: request.toJson(),
    );

    final authResponse = AuthResponse.fromJson(parseMap(response.data));
    
    // حفظ التوكن
    await _tokenStorage.saveToken(authResponse.token);
    await _tokenStorage.saveUserInfo(
      name: authResponse.name,
      email: authResponse.email,
    );

    return authResponse;
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.clearToken();
    await _tokenStorage.clearUserInfo();
  }
}
