import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/models/account_book_kinds/account_type.dart';

String accountTypeLabel(AppLocalizations l10n, AccountType type) {
  return switch (type) {
    AccountType.cash => l10n.cash,
    AccountType.bank => l10n.bank,
    AccountType.savings => l10n.savings,
    AccountType.credit => l10n.credit,
  };
}
