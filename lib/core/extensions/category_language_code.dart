import 'package:flutter/widgets.dart';

String categoryLanguageCodeFor(Locale locale) {
  if (locale.languageCode != 'zh') {
    return 'en';
  }
  final simplified =
      locale.scriptCode == 'Hans' ||
      locale.countryCode == 'CN' ||
      locale.countryCode == 'SG';
  return simplified ? 'zh_CN' : 'zh';
}
