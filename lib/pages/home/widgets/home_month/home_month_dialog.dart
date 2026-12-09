import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/date_time_extension.dart';
import 'package:money_manager/pages/home/widgets/home_month/home_month_cell.dart';
import 'package:money_manager/pages/home/widgets/home_month/home_month_year_bar.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/account_book_calendar/account_book_calendar.dart';

class HomeMonthDialog extends StatefulWidget {
  final DateTime month;
  final Locale locale;

  const HomeMonthDialog({required this.month, required this.locale, super.key});

  @override
  State<HomeMonthDialog> createState() => _HomeMonthDialogState();
}

class _HomeMonthDialogState extends State<HomeMonthDialog> {
  late int _year = widget.month.year;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final firstYear = AccountBookCalendar.firstDay.year;
    final lastYear = AccountBookCalendar.lastDay.year;
    return Dialog(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            HomeMonthYearBar(
              year: _year,
              locale: widget.locale,
              onPrevious: _year <= firstYear
                  ? null
                  : () => setState(() => _year -= 1),
              onNext: _year >= lastYear
                  ? null
                  : () => setState(() => _year += 1),
            ),
            for (var row = 0; row < 3; row++) ...[
              const SizedBox(height: AppSpacing.s),
              Row(
                children: [
                  for (var column = 0; column < 4; column++) ...[
                    if (column > 0) const SizedBox(width: AppSpacing.s),
                    Expanded(child: _cell(context, row * 4 + column + 1)),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _cell(BuildContext context, int month) {
    final monthDate = DateTime(_year, month).monthStart;
    return HomeMonthCell(
      month: monthDate,
      selected: monthDate.isSameMonth(widget.month),
      locale: widget.locale,
      onTap: () => Navigator.pop(context, monthDate),
    );
  }
}
