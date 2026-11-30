import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/cached_date_format.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/account_book_calendar/account_book_calendar.dart';

class RecordDateDialog extends StatefulWidget {
  final DateTime initial;
  final FirstDayOfWeek firstDayOfWeek;
  final Locale locale;

  const RecordDateDialog({
    required this.initial,
    required this.firstDayOfWeek,
    required this.locale,
    super.key,
  });

  @override
  State<RecordDateDialog> createState() => _RecordDateDialogState();
}

class _RecordDateDialogState extends State<RecordDateDialog> {
  late DateTime _day = DateTime(
    widget.initial.year,
    widget.initial.month,
    widget.initial.day,
  );
  late DateTime _focused = _day;

  void _shiftMonth(int delta) {
    final next = DateTime(_focused.year, _focused.month + delta);
    if (next.isBefore(AccountBookCalendar.firstDay) ||
        next.isAfter(AccountBookCalendar.lastDay)) {
      return;
    }
    setState(() => _focused = next);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final locale = widget.locale;
    final screen = MediaQuery.sizeOf(context);
    final cap = AppSpacing.xl * 16;
    final available = screen.width - AppSpacing.l * 2;
    final width = available < cap ? available : cap;
    final maxHeight = screen.height - AppSpacing.xl * 2;
    return Dialog(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      child: SizedBox(
        width: width,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(AppSpacing.l),
            children: [
              Text(
                cachedYearMonthDay(locale).format(_day),
                style: textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              Row(
                children: [
                  IconButton(
                    tooltip: context.l10n.previousMonth,
                    onPressed: () => _shiftMonth(-1),
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Expanded(
                    child: Text(
                      cachedYearMonth(locale).format(_focused),
                      style: textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  IconButton(
                    tooltip: context.l10n.nextMonth,
                    onPressed: () => _shiftMonth(1),
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
              SizedBox(
                height: AccountBookCalendar.extent(context, header: false),
                child: AccountBookCalendar(
                  focusedDay: _focused,
                  selectedDay: _day,
                  firstDayOfWeek: widget.firstDayOfWeek,
                  locale: locale,
                  onDaySelected: (selected, focused) {
                    setState(() {
                      _day = DateTime(
                        selected.year,
                        selected.month,
                        selected.day,
                      );
                      _focused = focused;
                    });
                  },
                  onPageChanged: (focused) {
                    if (focused.year == _focused.year &&
                        focused.month == _focused.month) {
                      return;
                    }
                    setState(() => _focused = focused);
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.s),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(context.l10n.cancel),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context, _day),
                    child: Text(context.l10n.done),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
