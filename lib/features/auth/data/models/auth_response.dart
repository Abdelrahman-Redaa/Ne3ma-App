import '../../../../core/utils/json_parser.dart';

/// نماذج استجابات المصادقة
class AuthResponse {
  final String name;
  final String email;
  final String token;

  AuthResponse({
    required this.name,
    required this.email,
    required this.token,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      name: pickString(json, ['name', 'Name']) ?? '',
      email: pickString(json, ['email', 'Email']) ?? '',
      token: pickString(json, ['token', 'Token']) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'token': token,
      };
}

class UserInfo {
  final String name;
  final String email;

  UserInfo({
    required this.name,
    required this.email,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
      };
}
