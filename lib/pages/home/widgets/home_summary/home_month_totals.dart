import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/pages/home/bloc/home_bloc.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_month_total.dart';
import 'package:money_manager/themes/app_themes.dart';

class HomeMonthTotals extends StatelessWidget {
  const HomeMonthTotals({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, (double, double)>(
      selector: (state) => (state.income, state.expense),
      builder: (context, totals) {
        final (income, expense) = totals;
        final locale = context.bookLocale;
        final scheme = Theme.of(context).colorScheme;
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.l,
            AppSpacing.l,
            AppSpacing.l,
            AppSpacing.s,
          ),
          child: Row(
            children: [
              Expanded(
                child: HomeMonthTotal(
                  label: context.l10n.income,
                  amount: formatAmount(income, locale: locale),
                  color: context.accountBookColor(income: true),
                  align: CrossAxisAlignment.start,
                ),
              ),
              Container(width: 1, height: 36, color: scheme.outline),
              Expanded(
                child: HomeMonthTotal(
                  label: context.l10n.expense,
                  amount: formatAmount(expense, locale: locale),
                  color: context.accountBookColor(income: false),
                  align: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
