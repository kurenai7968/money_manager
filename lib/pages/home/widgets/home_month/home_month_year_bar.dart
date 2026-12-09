import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/extensions/date_time_extension.dart';
import 'package:money_manager/core/utils/cached_date_format.dart';

class HomeMonthYearBar extends StatelessWidget {
  final int year;
  final Locale locale;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  const HomeMonthYearBar({
    required this.year,
    required this.locale,
    required this.onPrevious,
    required this.onNext,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          tooltip: context.l10n.previousYear,
          onPressed: onPrevious,
          icon: const Icon(Icons.chevron_left),
        ),
        Expanded(
          child: Text(
            cachedDateFormat(locale, 'y').format(DateTime(year).monthStart),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        IconButton(
          tooltip: context.l10n.nextYear,
          onPressed: onNext,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}
