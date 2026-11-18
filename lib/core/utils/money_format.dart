import 'package:intl/intl.dart';

final _decimalPatterns = <String, NumberFormat>{};

String formatAmount(
  double amount, {
  required String locale,
  bool signed = false,
}) {
  final negative = amount < 0;
  final scaled = (amount.abs() * 100).round();
  final pattern = _decimalPatterns.putIfAbsent(
    locale,
    () => NumberFormat.decimalPattern(locale),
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
