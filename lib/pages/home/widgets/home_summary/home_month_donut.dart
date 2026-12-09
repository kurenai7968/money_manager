import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/pages/home/bloc/home_bloc.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_donut_painter.dart';

class HomeMonthDonut extends StatelessWidget {
  const HomeMonthDonut({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, (double, double, double)>(
      selector: (state) => (state.income, state.expense, state.balance),
      builder: (context, totals) {
        final (income, expense, balance) = totals;
        final scheme = Theme.of(context).colorScheme;
        return SizedBox(
          width: 180,
          height: 180,
          child: RepaintBoundary(
            child: CustomPaint(
              painter: HomeDonutPainter(
                income: income,
                expense: expense,
                incomeColor: context.accountBookColor(income: true),
                expenseColor: context.accountBookColor(income: false),
                trackColor: scheme.outline,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.l10n.monthBalance,
                      style: Theme.of(context).textTheme.labelMedium
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                    Text(
                      formatAmount(balance, locale: context.bookLocale),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
