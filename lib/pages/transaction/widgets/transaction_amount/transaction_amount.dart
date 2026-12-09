import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionAmount extends StatelessWidget {
  const TransactionAmount({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<TransactionBloc, TransactionState, String>(
      selector: (state) => state.expression.display,
      builder: (context, display) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
          child: SizedBox(
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                display,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ),
        );
      },
    );
  }
}
