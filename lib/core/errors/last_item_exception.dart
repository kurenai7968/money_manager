import 'package:money_manager/core/errors/cache_exception.dart';

class LastItemException extends CacheException {
  const LastItemException() : super('At least one must remain.');
}
