import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/cached_date_format.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionDayHeader extends StatelessWidget {
  final DateTime day;
  final double expense;
  final Locale locale;
  final bool first;
  final bool collapsed;
  final VoidCallback onToggle;

  const TransactionDayHeader({
    required this.day,
    required this.expense,
    required this.locale,
    required this.first,
    required this.collapsed,
    required this.onToggle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.labelMedium
        ?.copyWith(color: scheme.onSurfaceVariant);
    return Semantics(
      button: true,
      expanded: !collapsed,
      child: InkWell(
        onTap: onToggle,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.l,
            first ? AppSpacing.s : AppSpacing.m,
            AppSpacing.l,
            AppSpacing.s,
          ),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Icon(
                  collapsed ? Icons.chevron_right : Icons.expand_more,
                  size: 18,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  cachedDateFormat(locale, 'M/d (E)').format(day),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style,
                ),
              ),
              if (expense > 0) ...[
                const SizedBox(width: AppSpacing.s),
                Flexible(
                  child: Text(
                    '${context.l10n.expense} ${formatAmount(expense, locale: locale)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: style,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
