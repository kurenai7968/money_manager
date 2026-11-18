import 'package:material_ui/material_ui.dart';
import 'package:money_manager/themes/app_themes.dart';

class AccountBookDayCell extends StatelessWidget {
  final DateTime day;
  final bool selected;
  final Widget? detail;
  final bool reserveDetail;

  const AccountBookDayCell({
    required this.day,
    required this.selected,
    required this.detail,
    required this.reserveDetail,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final label = Padding(
      padding: const EdgeInsets.all(AppSpacing.s),
      child: Text(
        '${day.day}',
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: selected ? scheme.onPrimary : scheme.onSurface),
      ),
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: selected
              ? DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    shape: BoxShape.circle,
                  ),
                  child: label,
                )
              : label,
        ),
        if (reserveDetail)
          SizedBox(
            height: _detailExtent(context),
            child: detail == null
                ? null
                : FittedBox(fit: BoxFit.scaleDown, child: detail),
          ),
      ],
    );
  }
}

double _detailExtent(BuildContext context) {
  final style = Theme.of(context).textTheme.labelMedium!;
  return MediaQuery.textScalerOf(context)
      .scale(style.fontSize! * style.height!);
}
