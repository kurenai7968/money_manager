import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/analysis/bloc/analysis_bloc.dart';
import 'package:money_manager/pages/analysis/bloc/analysis_state.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_breakdown.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_overview.dart';
import 'package:money_manager/themes/app_themes.dart';

class AnalysisBody extends StatelessWidget {
  const AnalysisBody({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    return BlocBuilder<AnalysisBloc, AnalysisState>(
      buildWhen: (previous, current) =>
          previous.rollup != current.rollup ||
          previous.categories != current.categories ||
          previous.accounts != current.accounts,
      builder: (context, state) {
        return ListView(
          padding: const EdgeInsets.all(AppSpacing.l),
          children: [
            AnalysisOverview(rollup: state.rollup, locale: locale),
            AnalysisBreakdown(
              rollup: state.rollup,
              categories: state.categories,
              accounts: state.accounts,
              locale: locale,
            ),
          ],
        );
      },
    );
  }
}
