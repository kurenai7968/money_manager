import 'package:material_ui/material_ui.dart';
import 'package:money_manager/themes/account_book_palette.dart';

class RecordCategoryMark extends StatelessWidget {
  final String icon;
  final Color color;
  final bool selected;

  const RecordCategoryMark({
    required this.icon,
    required this.color,
    required this.selected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? color : Colors.transparent,
                width: 2,
              ),
            ),
            child: CircleAvatar(
              backgroundColor: color,
              child: Icon(
                AccountBookPalette.icon(icon),
                color: scheme.onPrimary,
                size: 20,
              ),
            ),
          ),
          if (selected)
            Positioned(
              right: 0,
              bottom: 2,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: scheme.surface,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check_circle, size: 16, color: color),
              ),
            ),
        ],
      ),
    );
  }
}
