import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';

String? transactionErrorMessage(AppLocalizations l10n, TransactionError error) {
  return switch (error) {
    TransactionError.none => null,
    TransactionError.needAccount => l10n.needAccount,
    TransactionError.invalid => l10n.invalidTransaction,
    TransactionError.needDifferentAccounts => l10n.needDifferentAccounts,
    TransactionError.needCategory => l10n.needCategory,
    TransactionError.chooseAccount => l10n.chooseAccount,
  };
}
