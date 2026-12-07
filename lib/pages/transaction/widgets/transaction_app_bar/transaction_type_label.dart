import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';

String transactionTypeLabel(AppLocalizations l10n, TransactionType value) {
  return switch (value) {
    TransactionType.expense => l10n.expense,
    TransactionType.income => l10n.income,
    TransactionType.transfer => l10n.transfer,
  };
}
