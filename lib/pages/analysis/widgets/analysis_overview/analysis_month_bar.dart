import 'package:material_ui/material_ui.dart';

class AnalysisMonthBar extends StatelessWidget {
  final int month;
  final double value;
  final double maxValue;
  final bool current;

  const AnalysisMonthBar({
    required this.month,
    required this.value,
    required this.maxValue,
    required this.current,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: value / maxValue,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: current ? scheme.primary : scheme.outline,
                ),
              ),
            ),
          ),
        ),
        Text('$month'),
      ],
    );
  }
}
