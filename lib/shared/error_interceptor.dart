import 'package:dio/dio.dart';

import 'app_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final appException = switch (err.type) {
      DioExceptionType.connectionError ||
      DioExceptionType.unknown => const NetworkException(),
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.sendTimeout => const TimeoutException(),
      DioExceptionType.badResponse => ServerException(
        statusCode: err.response?.statusCode ?? 0,
        message: _parseMessage(err.response),
      ),
      _ => UnknownException(err.message ?? 'Error desconocido'),
    };

    handler.reject(err.copyWith(error: appException));
  }

  String _parseMessage(Response? response) {
    try {
      final data = response?.data;
      if (data is Map && data.containsKey('message')) {
        return data['message'] as String;
      }
    } catch (_) {}
    return 'Error del servidor (${response?.statusCode})';
  }
}
