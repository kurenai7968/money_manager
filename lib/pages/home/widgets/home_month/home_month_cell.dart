import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/utils/cached_date_format.dart';
import 'package:money_manager/themes/app_themes.dart';

class HomeMonthCell extends StatelessWidget {
  final DateTime month;
  final bool selected;
  final Locale locale;
  final VoidCallback onTap;

  const HomeMonthCell({
    required this.month,
    required this.selected,
    required this.locale,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(AppRadius.m);
    return Material(
      color: selected ? scheme.primary : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: selected ? BorderSide.none : BorderSide(color: scheme.outline),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: RoundedRectangleBorder(borderRadius: radius),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
          child: Text(
            cachedDateFormat(locale, 'MMM').format(month),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: selected ? scheme.onPrimary : scheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
