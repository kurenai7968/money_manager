import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/pages/record/widgets/record_account_sheet.dart';
import 'package:money_manager/pages/record/widgets/record_note_dialog.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/account_book_sheet.dart';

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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
      child: Row(
        children: [
          Expanded(
            child: _NoteButton(note: note, onNote: onNote),
          ),
          if (type != TransactionType.transfer)
            Expanded(
              child: _AccountButton(
                accounts: accounts,
                accountId: accountId,
                onAccount: onAccount,
              ),
            ),
        ],
      ),
    );
  }
}

class _NoteButton extends StatelessWidget {
  final String note;
  final ValueChanged<String> onNote;

  const _NoteButton({required this.note, required this.onNote});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton(
        onPressed: () => _edit(context),
        child: Text(
          note.isEmpty ? context.l10n.remark : note,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context) async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) => RecordNoteDialog(initial: note),
    );
    if (result != null && context.mounted) {
      onNote(result.trim());
    }
  }
}

class _AccountButton extends StatelessWidget {
  final List<AccountModel> accounts;
  final int? accountId;
  final ValueChanged<int> onAccount;

  const _AccountButton({
    required this.accounts,
    required this.accountId,
    required this.onAccount,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: TextButton(
        onPressed: accounts.isEmpty ? null : () => _pick(context),
        child: Text(
          _label(context),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  String _label(BuildContext context) {
    for (final account in accounts) {
      if (account.id == accountId) {
        return account.labelFor(context.categoryLanguageCode);
      }
    }
    return context.l10n.chooseAccount;
  }

  Future<void> _pick(BuildContext context) async {
    final selected = await showAccountBookSheet<int>(
      context: context,
      maxHeightFactor: 0.5,
      builder: (context) {
        return RecordAccountSheet(accounts: accounts, selectedId: accountId);
      },
    );
    if (selected != null && context.mounted) {
      onAccount(selected);
    }
  }
}
