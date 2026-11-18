import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/themes/app_themes.dart';

class HomeMonthTotals extends StatelessWidget {
  final double income;
  final double expense;
  final String locale;

  const HomeMonthTotals({
    required this.income,
    required this.expense,
    required this.locale,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
            child: _Total(
              label: context.l10n.income,
              amount: formatAmount(income, locale: locale),
              color: context.accountBookColor(income: true),
              align: CrossAxisAlignment.start,
            ),
          ),
          Container(width: 1, height: 36, color: scheme.outline),
          Expanded(
            child: _Total(
              label: context.l10n.expense,
              amount: formatAmount(expense, locale: locale),
              color: context.accountBookColor(income: false),
              align: CrossAxisAlignment.end,
            ),
          ),
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  final String label;
  final String amount;
  final Color color;
  final CrossAxisAlignment align;

  const _Total({
    required this.label,
    required this.amount,
    required this.color,
    required this.align,
  });

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).textTheme.labelMedium
        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(label, style: muted),
        Text(
          amount,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: color),
        ),
      ],
    );
  }
}
