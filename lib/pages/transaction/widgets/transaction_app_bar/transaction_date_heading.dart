import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/utils/cached_date_format.dart';

class TransactionDateHeading extends StatelessWidget {
  final DateTime day;
  final Locale locale;

  const TransactionDateHeading({
    required this.day,
    required this.locale,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      cachedYearMonthDay(locale).format(day),
      style: Theme.of(context).textTheme.titleMedium,
      textAlign: TextAlign.center,
    );
  }
}
