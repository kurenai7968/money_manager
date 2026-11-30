class AppException implements Exception {
  final String message;
  final Object? cause;

  const AppException(this.message, {this.cause});

  @override
  String toString() {
    final cause = this.cause;
    if (cause == null) return message;
    return '$message ($cause)';
  }
}
