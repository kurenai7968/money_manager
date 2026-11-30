import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';
import 'package:money_manager/themes/app_themes.dart';

class AccountBalanceHeader extends StatelessWidget {
  final bool credit;
  final double balance;
  final Locale locale;

  const AccountBalanceHeader({
    required this.credit,
    required this.balance,
    required this.locale,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            credit ? context.l10n.owed : context.l10n.balance,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            formatAmount(balance, locale: locale),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: credit ? Theme.of(context).colorScheme.primary : null,
            ),
          ),
        ],
      ),
    );
  }
}
