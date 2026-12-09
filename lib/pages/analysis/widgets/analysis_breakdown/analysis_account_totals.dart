import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/pages/analysis/bloc/analysis_bloc.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_breakdown/analysis_total_row.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/transaction/first_by_id.dart';

class AnalysisAccountTotals extends StatelessWidget {
  const AnalysisAccountTotals({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnalysisBloc, AnalysisState>(
      buildWhen: (previous, current) =>
          previous.rollup != current.rollup ||
          previous.accounts != current.accounts,
      builder: (context, state) {
        final locale = context.bookLocale;
        final languageCode = context.categoryLanguageCode;
        final accounts = firstById(state.accounts, (account) => account.id);
        final color = Theme.of(context).colorScheme.primary;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.xl),
            Text(
              context.l10n.accounts,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            for (final entry in state.rollup.byAccount)
              AnalysisTotalRow(
                color: color,
                title: accounts[entry.id]?.labelFor(languageCode) ?? '',
                amount: formatAmount(entry.amount, locale: locale),
              ),
          ],
        );
      },
    );
  }
}
