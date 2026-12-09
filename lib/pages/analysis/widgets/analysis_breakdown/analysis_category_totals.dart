import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/pages/analysis/bloc/analysis_bloc.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_breakdown/analysis_total_row.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/transaction/first_by_id.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

class AnalysisCategoryTotals extends StatelessWidget {
  const AnalysisCategoryTotals({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnalysisBloc, AnalysisState>(
      buildWhen: (previous, current) =>
          previous.rollup != current.rollup ||
          previous.categories != current.categories,
      builder: (context, state) {
        final locale = context.bookLocale;
        final languageCode = context.categoryLanguageCode;
        final categories = firstById(
          state.categories,
          (category) => category.id,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.xl),
            Text(
              context.l10n.categories,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            for (final entry in state.rollup.byCategory)
              AnalysisTotalRow(
                color: context.accountBookColor(
                  income: categories[entry.id]?.type == CategoryKind.income,
                ),
                title: categories[entry.id]?.labelFor(languageCode) ?? '',
                amount: formatAmount(entry.amount, locale: locale),
                share: entry.sharePercent == null
                    ? ''
                    : '${entry.sharePercent}%',
              ),
          ],
        );
      },
    );
  }
}
