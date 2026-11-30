import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/home/widgets/home_summary/home_donut_painter.dart';

class HomeMonthDonut extends StatelessWidget {
  final double income;
  final double expense;
  final String label;
  final String amount;

  const HomeMonthDonut({
    required this.income,
    required this.expense,
    required this.label,
    required this.amount,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 180,
      height: 180,
      child: RepaintBoundary(
        child: CustomPaint(
          painter: HomeDonutPainter(
            income: income,
            expense: expense,
            incomeColor: context.accountBookColor(income: true),
            expenseColor: context.accountBookColor(income: false),
            trackColor: scheme.outline,
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelMedium
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
                Text(amount, style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
