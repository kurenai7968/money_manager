import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/models/account_book_kinds/transaction_type.dart';
import 'package:money_manager/pages/record/widgets/record_app_bar/record_type_label.dart';
import 'package:money_manager/themes/app_themes.dart';

class RecordTypeBar extends StatelessWidget implements PreferredSizeWidget {
  static const double height = 48;

  final TransactionType selected;
  final ValueChanged<TransactionType> onSelected;

  const RecordTypeBar({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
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
                      child: _RecordTypeSegment(
                        label: recordTypeLabel(context.l10n, types[index]),
                        selected: selected == types[index],
                        onPressed: () => onSelected(types[index]),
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
  }
}

class _RecordTypeSegment extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onPressed;

  const _RecordTypeSegment({
    required this.label,
    required this.selected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.primary : scheme.onSurfaceVariant;
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: Size.zero,
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: const RoundedRectangleBorder(),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: color,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }
}
