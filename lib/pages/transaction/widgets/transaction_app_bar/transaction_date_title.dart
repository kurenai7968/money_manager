import 'dart:ui';

import 'package:money_manager/core/utils/cached_date_format.dart';

String transactionDateTitle(Locale locale, DateTime date) {
  return locale.languageCode == 'zh'
      ? cachedDateFormat(locale, 'M月d日').format(date)
      : cachedMonthDay(locale).format(date);
}
