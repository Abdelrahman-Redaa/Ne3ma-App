import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/storage_keys.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return TokenStorage(const FlutterSecureStorage());
});

class TokenStorage {
  TokenStorage(this._storage);

  final FlutterSecureStorage _storage;

  // الوظائف الأساسية
  Future<String?> read(String key) => _storage.read(key: key);

  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  Future<void> delete(String key) => _storage.delete(key: key);

  Future<void> clearAll() => _storage.deleteAll();

  // حفظ واسترجاع التوكن
  Future<void> saveToken(String token) async {
    await write(StorageKeys.authToken, token);
  }

  Future<String?> getToken() async {
    return await read(StorageKeys.authToken);
  }

  Future<void> clearToken() async {
    await delete(StorageKeys.authToken);
  }

  // حفظ واسترجاع معلومات المستخدم
  Future<void> saveUserInfo({
    required String name,
    required String email,
  }) async {
    await write(StorageKeys.userName, name);
    await write(StorageKeys.userEmail, email);
  }

  Future<Map<String, String?>> getUserInfo() async {
    final name = await read(StorageKeys.userName);
    final email = await read(StorageKeys.userEmail);
    return {
      'name': name,
      'email': email,
    };
  }

  Future<void> clearUserInfo() async {
    await delete(StorageKeys.userName);
    await delete(StorageKeys.userEmail);
  }

  // التحقق من وجود مستخدم مسجل
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
