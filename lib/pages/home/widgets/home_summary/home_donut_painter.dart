import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class HomeDonutPainter extends CustomPainter {
  final double income;
  final double expense;
  final Color incomeColor;
  final Color expenseColor;
  final Color trackColor;

  const HomeDonutPainter({
    required this.income,
    required this.expense,
    required this.incomeColor,
    required this.expenseColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 22
      ..strokeCap = StrokeCap.butt;
    final center = rect.center;
    final radius = size.shortestSide / 2 - 16;
    final arc = Rect.fromCircle(center: center, radius: radius);
    final total = income + expense;
    if (total == 0) {
      paint.color = trackColor;
      canvas.drawCircle(center, radius, paint);
      return;
    }
    final incomeSweep = (income / total) * math.pi * 2;
    paint.color = incomeColor;
    canvas.drawArc(arc, -math.pi / 2, incomeSweep, false, paint);
    paint.color = expenseColor;
    canvas.drawArc(
      arc,
      -math.pi / 2 + incomeSweep,
      math.pi * 2 - incomeSweep,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant HomeDonutPainter oldDelegate) {
    return oldDelegate.income != income ||
        oldDelegate.expense != expense ||
        oldDelegate.incomeColor != incomeColor ||
        oldDelegate.expenseColor != expenseColor ||
        oldDelegate.trackColor != trackColor;
  }
}
