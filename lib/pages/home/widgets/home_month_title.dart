import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/cached_date_format.dart';
import 'package:money_manager/pages/home/widgets/home_bar_icon_button.dart';
import 'package:money_manager/themes/app_themes.dart';

class HomeMonthTitle extends StatelessWidget {
  final DateTime month;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onPick;

  const HomeMonthTitle({
    required this.month,
    required this.onPrevious,
    required this.onNext,
    required this.onPick,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        HomeBarIconButton(
          tooltip: context.l10n.previousMonth,
          icon: Icons.chevron_left,
          onPressed: onPrevious,
        ),
        Flexible(
          child: Tooltip(
            message: context.l10n.chooseMonth,
            child: InkWell(
              onTap: onPick,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      cachedDateFormat(locale, 'yyyy-MM').format(month),
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  const Icon(Icons.expand_more, size: 18),
                ],
              ),
            ),
          ),
        ),
        HomeBarIconButton(
          tooltip: context.l10n.nextMonth,
          icon: Icons.chevron_right,
          onPressed: onNext,
        ),
      ],
    );
  }
}
