import 'package:material_ui/material_ui.dart';
import 'package:money_manager/themes/account_book_palette.dart';

class TransactionCategoryMark extends StatelessWidget {
  final String icon;
  final Color color;
  final bool selected;

  const TransactionCategoryMark({
    required this.icon,
    required this.color,
    required this.selected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? color : Colors.transparent,
        border: Border.all(color: selected ? color : scheme.outline),
      ),
      child: Icon(
        AccountBookPalette.icon(icon),
        color: selected ? scheme.onPrimary : scheme.onSurface,
        size: 20,
      ),
    );
  }
}
