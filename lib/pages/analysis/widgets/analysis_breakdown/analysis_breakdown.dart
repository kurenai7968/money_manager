import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/analysis/models/analysis_rollup/analysis_rollup.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_breakdown/analysis_total_row.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

class AnalysisBreakdown extends StatelessWidget {
  final AnalysisRollup rollup;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;
  final Locale locale;

  const AnalysisBreakdown({
    required this.rollup,
    required this.categories,
    required this.accounts,
    required this.locale,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final languageCode = context.categoryLanguageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.xl),
        Text(
          context.l10n.categories,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        for (final entry in rollup.byCategory)
          AnalysisTotalRow(
            color: context.accountBookColor(
              income: _category(entry.id)?.type == CategoryKind.income,
            ),
            title: _category(entry.id)?.labelFor(languageCode) ?? '',
            amount: formatAmount(entry.amount, locale: locale),
            share: entry.sharePercent == null ? '' : '${entry.sharePercent}%',
          ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          context.l10n.accounts,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        for (final entry in rollup.byAccount)
          AnalysisTotalRow(
            color: Theme.of(context).colorScheme.primary,
            title: _account(entry.id)?.labelFor(languageCode) ?? '',
            amount: formatAmount(entry.amount, locale: locale),
          ),
      ],
    );
  }

  CategoryModel? _category(int? id) {
    for (final category in categories) {
      if (category.id == id) {
        return category;
      }
    }
    return null;
  }

  AccountModel? _account(int? id) {
    for (final account in accounts) {
      if (account.id == id) {
        return account;
      }
    }
    return null;
  }
}
