import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/pages/record/bloc/record_bloc.dart';
import 'package:money_manager/pages/record/widgets/record_amount/record_error_message.dart';
import 'package:money_manager/themes/app_themes.dart';

class RecordErrorText extends StatelessWidget {
  final RecordError error;

  const RecordErrorText({required this.error, super.key});

  @override
  Widget build(BuildContext context) {
    final message = recordErrorMessage(context.l10n, error);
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
  }
}
