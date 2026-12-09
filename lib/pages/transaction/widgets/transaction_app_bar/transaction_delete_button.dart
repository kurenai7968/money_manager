import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/widgets/confirm_delete_dialog.dart';

class TransactionDeleteButton extends StatelessWidget {
  const TransactionDeleteButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => _delete(context),
      child: Text(context.l10n.delete),
    );
  }

  Future<void> _delete(BuildContext context) async {
    final confirmed = await showConfirmDeleteDialog(
      context,
      context.l10n.deleteTransactionMessage,
    );
    if (confirmed && context.mounted) {
      context.read<TransactionBloc>().add(const TransactionDeletePressed());
    }
  }
}
