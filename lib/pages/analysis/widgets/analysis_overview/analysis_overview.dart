import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/pages/analysis/models/analysis_rollup/analysis_rollup.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_overview/analysis_month_bars.dart';
import 'package:money_manager/themes/app_themes.dart';

class AnalysisOverview extends StatelessWidget {
  final AnalysisRollup rollup;
  final Locale locale;

  const AnalysisOverview({
    required this.rollup,
    required this.locale,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final muted = Theme.of(context).textTheme.bodyMedium
        ?.copyWith(color: scheme.onSurfaceVariant);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.comparedWithLastMonth,
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(color: scheme.onSurfaceVariant),
        ),
        Text(
          formatAmount(rollup.current, locale: locale),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Text(
          '${formatAmount(rollup.delta, locale: locale, signed: true)} · ${context.l10n.lastMonth} ${formatAmount(rollup.previous, locale: locale)}',
          style: muted,
        ),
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
  }
}
