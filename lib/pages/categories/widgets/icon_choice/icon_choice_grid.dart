import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/categories/widgets/icon_choice/category_icon_choice.dart';
import 'package:money_manager/themes/account_book_palette.dart';
import 'package:money_manager/themes/app_themes.dart';

class IconChoiceGrid extends StatelessWidget {
  final String? selected;
  final Color color;
  final ValueChanged<String> onSelected;

  const IconChoiceGrid({
    required this.selected,
    required this.color,
    required this.onSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.s,
      runSpacing: AppSpacing.s,
      children: [
        for (final key in AccountBookPalette.iconKeys)
          CategoryIconChoice(
            iconKey: key,
            selected: key == selected,
            color: color,
            onPressed: () => onSelected(key),
          ),
      ],
    );
  }
}
