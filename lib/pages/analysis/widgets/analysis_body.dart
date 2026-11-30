import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/analysis/models/analysis_rollup/analysis_rollup.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_breakdown/analysis_breakdown.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_overview/analysis_overview.dart';
import 'package:money_manager/themes/app_themes.dart';

class AnalysisBody extends StatelessWidget {
  final AnalysisRollup rollup;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;
  final Locale locale;

  const AnalysisBody({
    required this.rollup,
    required this.categories,
    required this.accounts,
    required this.locale,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: [
        AnalysisOverview(rollup: rollup, locale: locale),
        AnalysisBreakdown(
          rollup: rollup,
          categories: categories,
          accounts: accounts,
          locale: locale,
        ),
      ],
    );
  }
}
