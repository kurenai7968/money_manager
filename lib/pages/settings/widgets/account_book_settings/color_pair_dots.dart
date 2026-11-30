import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/enums/account_book_color.dart';
import 'package:money_manager/pages/settings/widgets/account_book_settings/color_dot.dart';
import 'package:money_manager/themes/app_themes.dart';

class ColorPairDots extends StatelessWidget {
  final AccountBookColorPair pair;

  const ColorPairDots({required this.pair, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ColorDot(color: pair.expense),
        const SizedBox(width: AppSpacing.xs),
        ColorDot(color: pair.income),
      ],
    );
  }
}
