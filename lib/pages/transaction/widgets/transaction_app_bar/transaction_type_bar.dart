import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/pages/transaction/bloc/transaction_bloc.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_type_label.dart';
import 'package:money_manager/pages/transaction/widgets/transaction_app_bar/transaction_type_segment.dart';
import 'package:money_manager/themes/app_themes.dart';

class TransactionTypeBar extends StatelessWidget
    implements PreferredSizeWidget {
  static const double height = 48;

  const TransactionTypeBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return BlocSelector<TransactionBloc, TransactionState, TransactionType>(
      selector: (state) => state.type,
      builder: (context, selected) {
        final scheme = Theme.of(context).colorScheme;
        final types = TransactionType.values;
        return SizedBox(
          height: height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
            child: Center(
              child: SizedBox(
                height: 40,
                child: Material(
                  color: scheme.surface,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: scheme.outline),
                    borderRadius: BorderRadius.circular(AppRadius.m),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var index = 0; index < types.length; index++) ...[
                        if (index > 0)
                          ColoredBox(
                            color: scheme.outline,
                            child: const SizedBox(width: 1),
                          ),
                        Expanded(
                          child: TransactionTypeSegment(
                            label: transactionTypeLabel(
                              context.l10n,
                              types[index],
                            ),
                            selected: selected == types[index],
                            onPressed: () => context
                                .read<TransactionBloc>()
                                .add(TransactionTypeSelected(types[index])),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
