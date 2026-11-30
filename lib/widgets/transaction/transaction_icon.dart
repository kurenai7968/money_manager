import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/models/category_model.dart';
import 'package:money_manager/themes/account_book_palette.dart';

class TransactionIcon extends StatelessWidget {
  final CategoryModel? category;
  final TransactionType type;

  const TransactionIcon({
    required this.category,
    required this.type,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final known = category;
    final IconData icon;
    final Color background;
    final Color foreground;
    if (known != null) {
      icon = AccountBookPalette.icon(known.icon);
      background = context.accountBookColor(
        income: type == TransactionType.income,
      );
      foreground = scheme.onPrimary;
    } else {
      background = scheme.surfaceContainerHighest;
      foreground = scheme.onSurface;
      icon = switch (type) {
        TransactionType.transfer => Icons.swap_horiz,
        _ => Icons.circle_outlined,
      };
    }
    return CircleAvatar(
      backgroundColor: background,
      child: Icon(icon, color: foreground),
    );
  }
}
