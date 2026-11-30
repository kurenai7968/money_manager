import 'package:money_manager/core/errors/app_exception.dart';
import 'package:money_manager/core/errors/cache_exception.dart';

/// Runs [action] and wraps any non-[AppException] error as [CacheException].
Future<T> guard<T>(String message, Future<T> Function() action) async {
  try {
    return await action();
  } on AppException {
    rethrow;
  } catch (error, stackTrace) {
    Error.throwWithStackTrace(
      CacheException(message, cause: error),
      stackTrace,
    );
  }
}
