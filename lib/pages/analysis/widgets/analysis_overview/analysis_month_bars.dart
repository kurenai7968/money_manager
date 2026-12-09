import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/analysis/widgets/analysis_overview/analysis_month_bar.dart';

class AnalysisMonthBars extends StatelessWidget {
  final List<DateTime> months;
  final List<double> values;
  final double maxValue;

  const AnalysisMonthBars({
    required this.months,
    required this.values,
    required this.maxValue,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var index = 0; index < months.length; index++)
            Expanded(
              child: AnalysisMonthBar(
                month: months[index].month,
                value: values[index],
                maxValue: maxValue,
                current: index == months.length - 1,
              ),
            ),
        ],
      ),
    );
  }
}
