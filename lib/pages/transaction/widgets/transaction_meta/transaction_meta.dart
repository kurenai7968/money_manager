import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_account/transaction_account_button.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_meta/transaction_note_button.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionMeta extends StatelessWidget {
  const TransactionMeta({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransactionBloc, TransactionState>(
      buildWhen: (previous, current) =>
          previous.note != current.note ||
          previous.type != current.type ||
          previous.accounts != current.accounts ||
          previous.accountId != current.accountId,
      builder: (context, state) {
        final showAccount = state.type != TransactionType.transfer;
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
                      child: TransactionAccountButton(
                        accounts: state.accounts,
                        accountId: state.accountId,
                        onAccount: (id) => context.read<TransactionBloc>().add(
                          TransactionAccountSelected(id),
                        ),
                      ),
                    ),
                  if (showAccount) const SizedBox(width: AppSpacing.m),
                  Expanded(
                    child: TransactionNoteButton(
                      note: state.note,
                      onNote: (note) => context.read<TransactionBloc>().add(
                        TransactionNoteChanged(note),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
