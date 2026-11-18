import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_book_kinds.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';
import 'package:money_manager/pages/record/bloc/record_event.dart';
import 'package:money_manager/pages/record/bloc/record_state.dart';
import 'package:money_manager/pages/record/widgets/record_category_grid.dart';
import 'package:money_manager/pages/record/widgets/record_transfer_fields.dart';

class RecordPicker extends StatelessWidget {
  const RecordPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecordBloc, RecordState>(
      buildWhen: (previous, current) =>
          previous.type != current.type ||
          previous.visibleCategories != current.visibleCategories ||
          previous.accounts != current.accounts ||
          previous.categoryId != current.categoryId ||
          previous.fromId != current.fromId ||
          previous.toId != current.toId,
      builder: (context, state) {
        if (state.type == TransactionType.transfer) {
          return RecordTransferFields(
            accounts: state.accounts,
            fromId: state.fromId,
            toId: state.toId,
            onFrom: (id) =>
                context.read<RecordBloc>().add(RecordTransferFromSelected(id)),
            onTo: (id) =>
                context.read<RecordBloc>().add(RecordTransferToSelected(id)),
          );
        }
        return RecordCategoryGrid(
          categories: state.visibleCategories,
          selectedId: state.categoryId,
          onSelected: (id) =>
              context.read<RecordBloc>().add(RecordCategorySelected(id)),
        );
      },
    );
  }
}
