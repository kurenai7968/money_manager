import 'package:material_ui/material_ui.dart';
import 'package:money_manager/models/enums/account_book_color.dart';
import 'package:money_manager/themes/account_book_palette.dart';

class ColorDot extends StatelessWidget {
  final AccountBookColor color;

  const ColorDot({required this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AccountBookPalette.of(color),
        shape: BoxShape.circle,
      ),
      child: const SizedBox.square(dimension: 12),
    );
  }
}
