import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/pages/accounts/bloc/account_form_bloc.dart';

String accountFormErrorLabel(AppLocalizations l10n, AccountFormError error) {
  return switch (error) {
    AccountFormError.none => '',
    AccountFormError.nameRequired => l10n.nameRequired,
    AccountFormError.archiveBlocked => l10n.archiveBlocked,
    AccountFormError.lastRemaining => l10n.keepOne,
  };
}
