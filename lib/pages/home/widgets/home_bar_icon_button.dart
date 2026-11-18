import 'package:material_ui/material_ui.dart';

class HomeBarIconButton extends StatelessWidget {
  static const double extent = 32;

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  const HomeBarIconButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon),
      iconSize: 22,
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      style: IconButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: EdgeInsets.zero,
        minimumSize: const Size(extent, extent),
        fixedSize: const Size(extent, extent),
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}
