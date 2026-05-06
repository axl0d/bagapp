sealed class AppException implements Exception {
  const AppException();
}

class NetworkException extends AppException {
  const NetworkException();
}

class ServerException extends AppException {
  final int statusCode;
  final String message;
  const ServerException({required this.statusCode, required this.message});
}

class TimeoutException extends AppException {
  const TimeoutException();
}

class UnknownException extends AppException {
  final String message;
  const UnknownException(this.message);
}

extension AppExceptionX on AppException {
  String get userMessage => switch (this) {
    NetworkException() =>
      'Sin conexión. Revisá tu internet e intentá de nuevo.',
    TimeoutException() => 'La conexión tardó demasiado. Intentá de nuevo.',
    ServerException(statusCode: final code) when code == 401 =>
      'Tu sesión expiró. Volvé a iniciar sesión.',
    ServerException(statusCode: final code) when code == 404 =>
      'No encontramos lo que buscabas.',
    ServerException(statusCode: final code) when code >= 500 =>
      'Hay un problema en el servidor. Intentá más tarde.',
    ServerException(:final message) => message,
    UnknownException(:final message) => message,
  };
}
