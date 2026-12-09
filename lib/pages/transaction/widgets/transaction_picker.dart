import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_category/transaction_category_grid.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_transfer/transaction_transfer_fields.dart';

class TransactionPicker extends StatelessWidget {
  const TransactionPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransactionBloc, TransactionState>(
      buildWhen: (previous, current) =>
          previous.type != current.type ||
          previous.visibleCategories != current.visibleCategories ||
          previous.accounts != current.accounts ||
          previous.categoryId != current.categoryId ||
          previous.fromId != current.fromId ||
          previous.toId != current.toId,
      builder: (context, state) {
        if (state.type == TransactionType.transfer) {
          return TransactionTransferFields(
            accounts: state.accounts,
            fromId: state.fromId,
            toId: state.toId,
            onFrom: (id) => context.read<TransactionBloc>().add(
              TransactionTransferFromSelected(id),
            ),
            onTo: (id) => context.read<TransactionBloc>().add(
              TransactionTransferToSelected(id),
            ),
          );
        }
        return TransactionCategoryGrid(
          categories: state.visibleCategories,
          selectedId: state.categoryId,
          onSelected: (id) => context.read<TransactionBloc>().add(
            TransactionCategorySelected(id),
          ),
        );
      },
    );
  }
}
