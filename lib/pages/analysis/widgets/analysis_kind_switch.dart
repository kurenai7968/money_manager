import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';
import 'package:money_manager/pages/analysis/bloc/analysis_bloc.dart';

class AnalysisKindSwitch extends StatelessWidget
    implements PreferredSizeWidget {
  static const double height = 48;

  const AnalysisKindSwitch({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AnalysisBloc, AnalysisState, CategoryKind>(
      selector: (state) => state.kind,
      builder: (context, kind) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _KindButton(
              label: context.l10n.expense,
              selected: kind == CategoryKind.expense,
              income: false,
              onPressed: () => context.read<AnalysisBloc>().add(
                const AnalysisKindSelected(CategoryKind.expense),
              ),
            ),
            _KindButton(
              label: context.l10n.income,
              selected: kind == CategoryKind.income,
              income: true,
              onPressed: () => context.read<AnalysisBloc>().add(
                const AnalysisKindSelected(CategoryKind.income),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _KindButton extends StatelessWidget {
  final String label;
  final bool selected;
  final bool income;
  final VoidCallback onPressed;

  const _KindButton({
    required this.label,
    required this.selected,
    required this.income,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? context.accountBookColor(income: income)
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return TextButton(
      onPressed: onPressed,
      child: Text(label, style: TextStyle(color: color)),
    );
  }
}
