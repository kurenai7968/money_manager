import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

class CategoryKindPicker extends StatelessWidget {
  final CategoryKind type;
  final ValueChanged<CategoryKind> onType;

  const CategoryKindPicker({
    required this.type,
    required this.onType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<CategoryKind>(
      segments: [
        ButtonSegment(
          value: CategoryKind.expense,
          label: Text(context.l10n.expense),
        ),
        ButtonSegment(
          value: CategoryKind.income,
          label: Text(context.l10n.income),
        ),
      ],
      selected: {type},
      onSelectionChanged: (value) => onType(value.first),
    );
  }
}
