import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/blocs/app_setting_bloc/app_setting_bloc.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/pages/home/bloc/home_bloc.dart';
import 'package:money_manager/pages/home/widgets/home_app_bar.dart';
import 'package:money_manager/pages/home/widgets/home_calendar_view.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_summary_view.dart';
import 'package:money_manager/pages/home/widgets/home_transaction_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          HomeBloc(accountBookService: context.read())
            ..add(const HomeInitialized()),
      child: BlocSelector<AppSettingBloc, AppSettingState, AppSettingModel>(
        selector: (state) => state.appSetting,
        builder: (context, appSetting) {
          return BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              final locale = context.formatLocale(appSetting);
              return Scaffold(
                appBar: HomeAppBar(
                  accounts: state.accounts,
                  selectedAccountId: state.selectedAccountId,
                  month: state.month,
                  view: state.view,
                  locale: locale,
                  onAccountSelected: (id) =>
                      context.read<HomeBloc>().add(HomeAccountSelected(id)),
                  onMonthShifted: (delta) =>
                      context.read<HomeBloc>().add(HomeMonthShifted(delta)),
                  onMonthSelected: (month) =>
                      context.read<HomeBloc>().add(HomeMonthSelected(month)),
                  onViewToggled: () =>
                      context.read<HomeBloc>().add(const HomeViewToggled()),
                ),
                body: state.view == HomeView.summary
                    ? HomeSummaryView(
                        income: state.income,
                        expense: state.expense,
                        balance: state.balance,
                        days: state.days,
                        categories: state.categories,
                        accounts: state.accounts,
                        locale: locale,
                        listPadding: EdgeInsets.only(
                          bottom: HomeTransactionButton.listClearance,
                        ),
                        onTransactionReturned: () => context
                            .read<HomeBloc>()
                            .add(const HomeInitialized()),
                      )
                    : HomeCalendarView(
                        month: state.month,
                        days: state.days,
                        categories: state.categories,
                        accounts: state.accounts,
                        selectedDay: state.selectedDay,
                        firstDayOfWeek: appSetting.firstDayOfWeek,
                        locale: locale,
                        onSelect: (day) =>
                            context.read<HomeBloc>().add(HomeDaySelected(day)),
                        listPadding: EdgeInsets.only(
                          bottom: HomeTransactionButton.listClearance,
                        ),
                        onTransactionReturned: () => context
                            .read<HomeBloc>()
                            .add(const HomeInitialized()),
                      ),
                floatingActionButton: HomeTransactionButton(
                  onReturned: () =>
                      context.read<HomeBloc>().add(const HomeInitialized()),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
