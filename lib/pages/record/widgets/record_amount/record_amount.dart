import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/record/models/amount_expression/amount_expression.dart';
import 'package:money_manager/themes/app_themes.dart';

class RecordAmount extends StatelessWidget {
  final AmountExpression expression;

  const RecordAmount({required this.expression, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
      child: SizedBox(
        width: double.infinity,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerEnd,
          child: Text(
            expression.display,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
    );
  }
}
