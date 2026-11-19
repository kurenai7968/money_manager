import 'dart:ui';

import 'package:intl/intl.dart';

final _decimalPatterns = <String, NumberFormat>{};

String formatAmount(
  double amount, {
  required Locale locale,
  bool signed = false,
}) {
  final negative = amount < 0;
  final scaled = (amount.abs() * 100).round();
  final name = locale.toString();
  final pattern = _decimalPatterns.putIfAbsent(
    name,
    () => NumberFormat.decimalPattern(name),
  );
  final whole = pattern.format(scaled ~/ 100);
  final fraction = scaled % 100;
  final text = fraction == 0
      ? whole
      : '$whole.${fraction.toString().padLeft(2, '0')}';
  if (!signed || amount == 0) {
    return negative ? '-$text' : text;
  }
  return negative ? '-$text' : '+$text';
}
