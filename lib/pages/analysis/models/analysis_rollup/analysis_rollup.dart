import 'package:equatable/equatable.dart';
import 'package:money_manager/pages/analysis/models/analysis_rollup/analysis_total.dart';

class AnalysisRollup extends Equatable {
  final List<DateTime> months;
  final List<double> monthValues;
  final List<AnalysisTotal> byCategory;
  final List<AnalysisTotal> byAccount;

  const AnalysisRollup({
    required this.months,
    required this.monthValues,
    required this.byCategory,
    required this.byAccount,
  });

  double get current => monthValues.last;

  double get previous => monthValues[monthValues.length - 2];

  double get delta => current - previous;

  double get maxValue {
    var max = 1.0;
    for (final value in monthValues) {
      if (value > max) {
        max = value;
      }
    }
    return max;
  }

  @override
  List<Object?> get props => [months, monthValues, byCategory, byAccount];
}
