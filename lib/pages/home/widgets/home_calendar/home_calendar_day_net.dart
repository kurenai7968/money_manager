import 'package:material_ui/material_ui.dart';
import 'package:money_manager/core/extensions/context_extension.dart';
import 'package:money_manager/core/utils/money_format.dart';

class HomeCalendarDayNet extends StatelessWidget {
  final double net;
  final Locale locale;

  const HomeCalendarDayNet({
    required this.net,
    required this.locale,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      formatAmount(net, locale: locale, signed: true),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.labelMedium
          ?.copyWith(color: context.accountBookColor(income: net > 0)),
    );
  }
}
