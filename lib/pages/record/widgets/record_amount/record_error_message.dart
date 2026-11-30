import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';

String? recordErrorMessage(AppLocalizations l10n, RecordError error) {
  return switch (error) {
    RecordError.none => null,
    RecordError.needAccount => l10n.needAccount,
    RecordError.invalid => l10n.invalidTransaction,
    RecordError.needDifferentAccounts => l10n.needDifferentAccounts,
    RecordError.needCategory => l10n.needCategory,
    RecordError.chooseAccount => l10n.chooseAccount,
  };
}
