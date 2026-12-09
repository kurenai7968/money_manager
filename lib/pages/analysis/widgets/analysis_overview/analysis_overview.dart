import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/analysis/bloc/analysis_bloc.dart';
import 'package:money_manager/pages/analysis/models/analysis_rollup/analysis_rollup.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_overview/analysis_comparison.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_overview/analysis_month_bars.dart';
import 'package:money_manager/themes/app_themes.dart';

class AnalysisOverview extends StatelessWidget {
  const AnalysisOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AnalysisBloc, AnalysisState, AnalysisRollup>(
      selector: (state) => state.rollup,
      builder: (context, rollup) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnalysisComparison(rollup: rollup, locale: context.bookLocale),
            const SizedBox(height: AppSpacing.xl),
            Text(
              context.l10n.lastSixMonths,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.m),
            AnalysisMonthBars(
              months: rollup.months,
              values: rollup.monthValues,
              maxValue: rollup.maxValue,
            ),
          ],
        );
      },
    );
  }
}
