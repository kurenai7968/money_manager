import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/account_model.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/pages/record/widgets/record_category/record_category_grid.dart';
import 'package:money_manager/pages/record/widgets/record_transfer/record_transfer_fields.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';

class RecordPicker extends StatelessWidget {
  final TransactionType type;
  final List<CategoryModel> categories;
  final List<AccountModel> accounts;
  final int? categoryId;
  final int? fromId;
  final int? toId;
  final ValueChanged<int> onCategory;
  final ValueChanged<int> onFrom;
  final ValueChanged<int> onTo;

  const RecordPicker({
    required this.type,
    required this.categories,
    required this.accounts,
    required this.categoryId,
    required this.fromId,
    required this.toId,
    required this.onCategory,
    required this.onFrom,
    required this.onTo,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (type == TransactionType.transfer) {
      return RecordTransferFields(
        accounts: accounts,
        fromId: fromId,
        toId: toId,
        onFrom: onFrom,
        onTo: onTo,
      );
    }
    return RecordCategoryGrid(
      categories: categories,
      selectedId: categoryId,
      onSelected: onCategory,
    );
  }
}
