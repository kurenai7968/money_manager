import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/l10n/app_localizations.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';
import 'package:money_manager/pages/record/bloc/record_state.dart';
import 'package:money_manager/pages/record/models/amount_expression.dart';
import 'package:money_manager/themes/app_themes.dart';

class RecordErrorText extends StatelessWidget {
  const RecordErrorText({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<RecordBloc, RecordState, RecordError>(
      selector: (state) => state.error,
      builder: (context, error) {
        final message = _message(context.l10n, error);
        if (message == null) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
          child: Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: Theme.of(context).colorScheme.error),
          ),
        );
      },
    );
  }
}

class RecordAmount extends StatelessWidget {
  const RecordAmount({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<RecordBloc, RecordState, AmountExpression>(
      selector: (state) => state.expression,
      builder: (context, expression) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
          child: SizedBox(
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                expression.display,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
        );
      },
    );
  }
}

String? _message(AppLocalizations l10n, RecordError error) {
  return switch (error) {
    RecordError.none => null,
    RecordError.needAccount => l10n.needAccount,
    RecordError.invalid => l10n.invalidTransaction,
    RecordError.needDifferentAccounts => l10n.needDifferentAccounts,
    RecordError.needCategory => l10n.needCategory,
    RecordError.chooseAccount => l10n.chooseAccount,
  };
}
