import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';
import 'package:money_manager/pages/record/bloc/record_event.dart';
import 'package:money_manager/pages/record/bloc/record_state.dart';
import 'package:money_manager/pages/record/widgets/record_account_sheet.dart';
import 'package:money_manager/pages/record/widgets/record_note_dialog.dart';
import 'package:money_manager/themes/app_themes.dart';
import 'package:money_manager/widgets/account_book_sheet.dart';

class RecordMeta extends StatelessWidget {
  const RecordMeta({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecordBloc, RecordState>(
      buildWhen: (previous, current) =>
          previous.note != current.note ||
          previous.type != current.type ||
          previous.accounts != current.accounts ||
          previous.accountId != current.accountId,
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
          child: Row(
            children: [
              Expanded(child: _NoteButton(note: state.note)),
              if (state.type != TransactionType.transfer)
                Expanded(child: _AccountButton(state: state)),
            ],
          ),
        );
      },
    );
  }
}

class _NoteButton extends StatelessWidget {
  final String note;

  const _NoteButton({required this.note});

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
      context.read<RecordBloc>().add(RecordNoteChanged(result.trim()));
    }
  }
}

class _AccountButton extends StatelessWidget {
  final RecordState state;

  const _AccountButton({required this.state});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: TextButton(
        onPressed: state.accounts.isEmpty ? null : () => _pick(context),
        child: Text(
          _label(context),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  String _label(BuildContext context) {
    for (final account in state.accounts) {
      if (account.id == state.accountId) {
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
        return RecordAccountSheet(
          accounts: state.accounts,
          selectedId: state.accountId,
        );
      },
    );
    if (selected != null && context.mounted) {
      context.read<RecordBloc>().add(RecordAccountSelected(selected));
    }
  }
}
