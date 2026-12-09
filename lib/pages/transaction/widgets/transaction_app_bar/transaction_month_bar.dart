import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/cached_date_format.dart';

class TransactionMonthBar extends StatelessWidget {
  final DateTime focused;
  final Locale locale;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const TransactionMonthBar({
    required this.focused,
    required this.locale,
    required this.onPrevious,
    required this.onNext,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium;
    return Row(
      children: [
        IconButton(
          tooltip: context.l10n.previousMonth,
          onPressed: onPrevious,
          icon: const Icon(Icons.chevron_left),
        ),
        Expanded(
          child: Text(
            cachedYearMonth(locale).format(focused),
            style: style,
            textAlign: TextAlign.center,
          ),
        ),
        IconButton(
          tooltip: context.l10n.nextMonth,
          onPressed: onNext,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}
