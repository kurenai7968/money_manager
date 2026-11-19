import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:money_manager/core/utils/money_format.dart';

void main() {
  test('formats grouped amounts and signs', () {
    expect(formatAmount(18200.0, locale: const Locale('en')), '18,200');
    expect(formatAmount(12.5, locale: const Locale('en')), '12.50');
    expect(
      formatAmount(-86.0, locale: const Locale('en'), signed: true),
      '-86',
    );
    expect(
      formatAmount(18200.0, locale: const Locale('en'), signed: true),
      '+18,200',
    );
  });
}
