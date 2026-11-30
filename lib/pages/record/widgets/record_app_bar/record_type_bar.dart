import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/pages/record/widgets/record_app_bar/record_type_label.dart';

class RecordTypeBar extends StatelessWidget implements PreferredSizeWidget {
  static const double height = 48;

  final TransactionType selected;
  final ValueChanged<TransactionType> onSelected;

  const RecordTypeBar({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Row(
        children: [
          for (final type in TransactionType.values)
            Expanded(
              child: TextButton(
                onPressed: () => onSelected(type),
                child: Text(
                  recordTypeLabel(context.l10n, type),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected == type
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                    fontWeight: selected == type
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
