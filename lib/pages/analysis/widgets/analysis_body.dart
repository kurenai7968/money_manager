import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_breakdown/analysis_account_totals.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_breakdown/analysis_category_totals.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_overview/analysis_overview.dart';
import 'package:money_manager/themes/app_themes.dart';

class AnalysisBody extends StatelessWidget {
  const AnalysisBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.l),
      children: const [
        AnalysisOverview(),
        AnalysisCategoryTotals(),
        AnalysisAccountTotals(),
      ],
    );
  }
}
