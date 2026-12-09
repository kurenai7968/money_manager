import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/date_time_extension.dart';
import 'package:money_manager/models/day_account_book.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/pages/home/widgets/home_calendar/home_calendar_day_net.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/account_book_calendar/account_book_calendar.dart';

class HomeCalendarMonth extends StatelessWidget {
  final DateTime focused;
  final DateTime? selected;
  final List<DayAccountBook> days;
  final FirstDayOfWeek firstDayOfWeek;
  final Locale locale;
  final ValueChanged<DateTime> onSelect;

  const HomeCalendarMonth({
    required this.focused,
    required this.selected,
    required this.days,
    required this.firstDayOfWeek,
    required this.locale,
    required this.onSelect,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
      child: SizedBox(
        height: AccountBookCalendar.extent(context, header: false),
        child: AccountBookCalendar(
          focusedDay: focused,
          selectedDay: selected,
          firstDayOfWeek: firstDayOfWeek,
          locale: locale,
          enableSwipe: false,
          onDaySelected: (day, _) => onSelect(day.dateOnly),
          dayDetail: (context, day) {
            final net = netOn(days, day);
            if (net == 0) {
              return null;
            }
            return HomeCalendarDayNet(net: net, locale: locale);
          },
        ),
      ),
    );
  }
}
