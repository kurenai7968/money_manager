import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/pages/record/widgets/record_account/record_account_button.dart';
import 'package:money_manager/pages/record/widgets/record_meta/record_note_button.dart';
import 'package:money_manager/themes/app_themes.dart';

class RecordMeta extends StatelessWidget {
  final String note;
  final TransactionType type;
  final List<AccountModel> accounts;
  final int? accountId;
  final ValueChanged<String> onNote;
  final ValueChanged<int> onAccount;

  const RecordMeta({
    required this.note,
    required this.type,
    required this.accounts,
    required this.accountId,
    required this.onNote,
    required this.onAccount,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final showAccount = type != TransactionType.transfer;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.l,
        AppSpacing.m,
        AppSpacing.l,
        0,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            children: [
              if (showAccount)
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: (constraints.maxWidth - AppSpacing.m) / 2,
                  ),
                  child: RecordAccountButton(
                    accounts: accounts,
                    accountId: accountId,
                    onAccount: onAccount,
                  ),
                ),
              if (showAccount) const SizedBox(width: AppSpacing.m),
              Expanded(
                child: RecordNoteButton(note: note, onNote: onNote),
              ),
            ],
          );
        },
      ),
    );
  }
}
