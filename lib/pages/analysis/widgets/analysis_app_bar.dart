import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/widgets/base_app_bar.dart';
import 'package:money_manager/models/account_book_kinds/category_kind.dart';

class AnalysisAppBar extends StatelessWidget implements PreferredSizeWidget {
  final CategoryKind kind;
  final ValueChanged<CategoryKind> onKind;

  const AnalysisAppBar({required this.kind, required this.onKind, super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 48);

  @override
  Widget build(BuildContext context) {
    return BaseAppBar(
      title: Text(context.l10n.analysis),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () => onKind(CategoryKind.expense),
              child: Text(
                context.l10n.expense,
                style: TextStyle(
                  color: kind == CategoryKind.expense
                      ? context.accountBookColor(income: false)
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            TextButton(
              onPressed: () => onKind(CategoryKind.income),
              child: Text(
                context.l10n.income,
                style: TextStyle(
                  color: kind == CategoryKind.income
                      ? context.accountBookColor(income: true)
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
