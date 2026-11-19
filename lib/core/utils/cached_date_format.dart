import 'dart:ui';

import 'package:intl/intl.dart';

final _formats = <String, DateFormat>{};

DateFormat cachedDateFormat(Locale locale, String pattern) {
  final name = locale.toString();
  return _formats.putIfAbsent(
    '$name|$pattern',
    () => DateFormat(pattern, name),
  );
}

DateFormat cachedYearMonth(Locale locale) {
  final name = locale.toString();
  return _formats.putIfAbsent('$name|yMMMM', () => DateFormat.yMMMM(name));
}

DateFormat cachedMonthDay(Locale locale) {
  final name = locale.toString();
  return _formats.putIfAbsent('$name|MMMd', () => DateFormat.MMMd(name));
}

DateFormat cachedYearMonthDay(Locale locale) {
  final name = locale.toString();
  return _formats.putIfAbsent('$name|yMMMEd', () => DateFormat.yMMMEd(name));
}
