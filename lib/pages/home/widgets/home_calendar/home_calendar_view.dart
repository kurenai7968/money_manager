import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/extensions/date_time_extension.dart';
import 'package:money_manager/models/day_account_book.dart';
import 'package:money_manager/pages/home/bloc/home_bloc.dart';
import 'package:money_manager/pages/home/widgets/home_calendar/home_calendar_month.dart';
import 'package:money_manager/pages/home/widgets/home_transaction_button.dart';
import 'package:money_manager/widgets/transaction/transaction_list.dart';

class HomeCalendarView extends StatelessWidget {
  const HomeCalendarView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          previous.month != current.month ||
          previous.days != current.days ||
          previous.categories != current.categories ||
          previous.accounts != current.accounts ||
          previous.selectedDay != current.selectedDay,
      builder: (context, state) {
        final setting = context.appSetting;
        final locale = context.formatLocale(setting);
        final selected = state.selectedDay;
        final selectedBook = _accountBookOn(state.days, selected);
        final focused = selected != null && selected.isSameMonth(state.month)
            ? selected
            : state.month.monthStart;
        return Column(
          children: [
            HomeCalendarMonth(
              focused: focused,
              selected: selected,
              days: state.days,
              firstDayOfWeek: setting.firstDayOfWeek,
              locale: locale,
              onSelect: (day) =>
                  context.read<HomeBloc>().add(HomeDaySelected(day)),
            ),
            Expanded(
              child: selectedBook == null
                  ? const SizedBox.shrink()
                  : TransactionList(
                      days: [selectedBook],
                      categories: state.categories,
                      accounts: state.accounts,
                      locale: locale,
                      padding: const EdgeInsets.only(
                        bottom: HomeTransactionButton.listClearance,
                      ),
                      onReturned: () =>
                          context.read<HomeBloc>().add(const HomeInitialized()),
                    ),
            ),
          ],
        );
      },
    );
  }
}

DayAccountBook? _accountBookOn(List<DayAccountBook> days, DateTime? day) {
  if (day == null) {
    return null;
  }
  for (final item in days) {
    if (item.day.isSameDate(day)) {
      return item;
    }
  }
  return null;
}
