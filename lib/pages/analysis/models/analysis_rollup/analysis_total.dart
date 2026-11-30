import 'package:equatable/equatable.dart';

class AnalysisTotal extends Equatable {
  final int? id;
  final double amount;
  final int? sharePercent;

  const AnalysisTotal({
    required this.id,
    required this.amount,
    this.sharePercent,
  });

  @override
  List<Object?> get props => [id, amount, sharePercent];
}
