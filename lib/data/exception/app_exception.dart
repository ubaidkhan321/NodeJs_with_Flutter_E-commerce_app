class AppException implements Exception {
  String prefex;
  String message;
  AppException({this.message = "", this.prefex = ""});
  @override
  String toString() => 'Message : $message, Prefex : $prefex';
}

class NetworkException extends AppException {
  NetworkException(
      [String message = "No Internet Connection",
      String prefex = "Internet Error"])
      : super(message: message, prefex: prefex);
}

class BadException extends AppException {
  BadException([String message = "Bad Request", String prefex = "Client Error"])
      : super(message: message, prefex: prefex);
}

class ServerException extends AppException {
  ServerException(
      [String message = "Server error occurred",
      String prefex = "Server Error"])
      : super(message: message, prefex: prefex);
}

class UnauthorizedException extends AppException {
  UnauthorizedException([
    String message = "Unauthorized User",
    String prefex = "Authentication Error",
  ]) : super(message: message, prefex: prefex);
}
