import 'package:dio/dio.dart';

class ApiException implements Exception {
  ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;

  static ApiException fromDio(DioException error) {
    final response = error.response;
    final statusCode = response?.statusCode;
    final data = response?.data;

    if (data is Map<String, dynamic>) {
      final message = data['message'] ??
          data['title'] ??
          data['error'] ??
          data['errors']?.toString();
      if (message != null) {
        return ApiException(message.toString(), statusCode: statusCode);
      }
    } else if (data is String && data.isNotEmpty) {
      return ApiException(data, statusCode: statusCode);
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException('انتهت مهلة الاتصال', statusCode: statusCode);
      case DioExceptionType.connectionError:
        return ApiException('خطأ في الاتصال بالإنترنت', statusCode: statusCode);
      default:
        break;
    }

    if (statusCode == 401) {
      return ApiException('بيانات الدخول غير صحيحة', statusCode: statusCode);
    }
    if (statusCode == 400) {
      return ApiException('بيانات غير صحيحة', statusCode: statusCode);
    }
    if (statusCode == 404) {
      return ApiException('العنصر غير موجود', statusCode: statusCode);
    }
    if (statusCode != null && statusCode >= 500) {
      return ApiException('خطأ في الخادم، يرجى المحاولة لاحقاً', statusCode: statusCode);
    }

    return ApiException(
      error.message ?? 'حدث خطأ، يرجى المحاولة مرة أخرى',
      statusCode: statusCode,
    );
  }
}

String apiErrorMessage(Object error) {
  if (error is ApiException) return error.message;
  if (error is DioException) return ApiException.fromDio(error).message;
  return error.toString();
}
