import 'package:money_manager/core/errors/app_exception.dart';

class CacheException extends AppException {
  const CacheException(super.message, {super.cause});
}
