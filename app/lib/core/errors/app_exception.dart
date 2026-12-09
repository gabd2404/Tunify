class AppException implements Exception {
  final String message;
  final int? code;

  const AppException(
    this.message, {
    this.code,
  });

  factory AppException.network() =>
      const AppException(
        "No internet connection",
      );

  factory AppException.timeout() =>
      const AppException(
        "Connection timeout",
      );

  factory AppException.unauthorized() =>
      const AppException(
        "Unauthorized",
        code: 401,
      );

  factory AppException.server() =>
      const AppException(
        "Server error",
        code: 500,
      );

  factory AppException.unknown() =>
      const AppException(
        "Unexpected error",
      );

  @override
  String toString() => message;
}